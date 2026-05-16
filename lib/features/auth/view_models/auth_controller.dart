import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import 'package:barber_app/data/api/api_client.dart';
import 'package:barber_app/data/api/api_url.dart';
import 'package:barber_app/utils/helper/ToastMsg/toast_message.dart';
import 'package:barber_app/data/local/shared_prefe.dart';
import 'package:barber_app/data/local/shared_prefe.dart';
import 'package:barber_app/utils/app_const/app_const.dart';
import 'package:barber_app/utils/helper/token_manager/token_manager.dart';

class AuthController extends GetxController {
  RxBool isSignInScreen = true.obs;
  RxString selectedRole = ''.obs;

  RxBool isSubmitting = false.obs;
  RxBool isVerifying = false.obs;
  RxBool isLoggingIn = false.obs;
  RxBool isSendingForgotOtp = false.obs;
  RxBool isForgetPasswordFlow = false.obs;
  RxBool isResettingPassword = false.obs;

  Rx<File?> selectedLicenseImage = Rx<File?>(null);

  Future<void> pickLicenseImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedLicenseImage.value = File(image.path);
    }
  }

  RxInt timerSeconds = 30.obs;
  Timer? _timer;

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController otpController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      selectedRole.value = Get.arguments.toString();
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void toggleScreen(bool isSignIn) {
    isSignInScreen.value = isSignIn;
  }

  void goToForgotPassword() {
    Get.toNamed(AppRoutes.forgotPasswordScreen);
  }

  void goToVerifyOtp() {
    Get.toNamed(AppRoutes.verifyOtpScreen);
  }

  void goToSetNewPassword() {
    Get.toNamed(AppRoutes.setNewPasswordScreen);
  }

  void returnToLogin() {
    Get.until((route) => Get.currentRoute == AppRoutes.authScreen);
    isSignInScreen.value = true;
  }

  void startResendTimer() {
    timerSeconds.value = 30;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timerSeconds.value > 0) {
        timerSeconds.value--;
      } else {
        _timer?.cancel();
      }
    });
  }

  Future<void> handleSignIn() async {
    if (emailController.text.trim().isEmpty || passwordController.text.trim().isEmpty) {
      showCustomSnackBar("Email and password cannot be empty", isError: true);
      return;
    }

    isLoggingIn.value = true;

    try {
      Map<String, String> body = {
        "email": emailController.text.trim(),
        "password": passwordController.text.trim()
      };

      var response = await ApiClient.postData(
        ApiUrl.login,
        jsonEncode(body),
      );

      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse?['message'] ?? "Logged in successfully";
        showCustomSnackBar(successMsg, isError: false);
        
        var data = jsonResponse?['data'];
        String accessToken = jsonResponse?['accessToken'] ?? "";
        String refreshToken = jsonResponse?['refreshToken'] ?? "";
        String role = data != null ? (data['role'] ?? "") : "";
        String email = emailController.text.trim();
        
        await TokenManager.saveTokens(
          accessToken: accessToken,
          refreshToken: refreshToken,
          email: email,
          role: role,
        );

        if (role == 'consumer' || role == 'customer') {
          Get.offAllNamed(AppRoutes.customerNavBar);
        } else {
          // Save the business created status locally
          bool isBusinessCreated = false;
          bool isFoundedMember = false;
          if (data != null) {
            if (data['isBusinessCreated'] == true) {
              isBusinessCreated = true;
            }
            if (data['isFoundedMember'] == true) {
              isFoundedMember = true;
            }
          }
          await TokenManager.setBusinessCreated(isBusinessCreated);
          await TokenManager.setFoundedMember(isFoundedMember);
          
          // Navigation logic
          if (!isBusinessCreated) {
            Get.offAllNamed(AppRoutes.buildProfileScreen);
          } else {
            // If business is created, go to Home. 
            // The Home/Membership controller will handle the subscription check.
            Get.offAllNamed(AppRoutes.providerNavBar);
          }
        }
      } else {
        String errorMsg = jsonResponse?['message'] ?? "Login failed";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error in handleSignIn: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isLoggingIn.value = false;
    }
  }

  Future<void> handleCreateAccount() async {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty ||
        confirmPasswordController.text.trim().isEmpty) {
      showCustomSnackBar("Fields cannot be empty", isError: true);
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      showCustomSnackBar("Passwords do not match", isError: true);
      return;
    }

    String apiRole = selectedRole.value;
    if (apiRole == 'customer' || apiRole == 'consumer') {
      apiRole = 'consumer';
    } else if (apiRole == 'provider' || apiRole == 'serviceProvider') {
      apiRole = 'serviceProvider';
    } else if (apiRole.isEmpty) {
      apiRole = 'consumer';
    }

    isForgetPasswordFlow.value = false;
    isSubmitting.value = true;

    try {
      Map<String, dynamic> userData = {
        "userName": nameController.text.trim(),
        "email": emailController.text.trim(),
        "password": passwordController.text,
        "confirmPassword": confirmPasswordController.text,
        "role": apiRole,
      };

      dynamic response;

      if (apiRole == 'serviceProvider') {
        if (selectedLicenseImage.value == null) {
          showCustomSnackBar("License image is required", isError: true);
          isSubmitting.value = false;
          return;
        }
        Map<String, String> body = {
          "data": jsonEncode(userData)
        };
        response = await ApiClient.postMultipartData(
          ApiUrl.createUser,
          body,
          multipartBody: [MultipartBody("license", selectedLicenseImage.value!)]
        );
      } else {
        response = await ApiClient.postData(
          ApiUrl.createUser,
          jsonEncode(userData),
        );
      }

      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse?['message'] ?? "Account created successfully. Please verify OTP.";
        showCustomSnackBar(successMsg, isError: false);
        
        startResendTimer();
        // Navigate to OTP Screen
        goToVerifyOtp();
      } else {
        String errorMsg = jsonResponse?['message'] ?? "Registration failed";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error in handleCreateAccount: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> handleVerifyOtp() async {
    if (otpController.text.trim().isEmpty) {
      showCustomSnackBar("OTP cannot be empty", isError: true);
      return;
    }

    isVerifying.value = true;

    try {
      Map<String, dynamic> body = {};
      String endpoint = "";

      if (isForgetPasswordFlow.value) {
        endpoint = ApiUrl.verifyResetOtp;
        body = {
          "otp": otpController.text.trim()
        };
      } else {
        endpoint = ApiUrl.verifyRegistration;
        body = {
          "email": emailController.text.trim(),
          "otp": otpController.text.trim(),
        };
      }

      var response = await ApiClient.postData(
        endpoint,
        jsonEncode(body),
      );

      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse?['message'] ?? "Verified successfully";
        showCustomSnackBar(successMsg, isError: false);

        if (isForgetPasswordFlow.value) {
          goToSetNewPassword();
        } else {
          returnToLogin();
        }
      } else {
        String errorMsg = jsonResponse?['message'] ?? "Verification failed";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error in handleVerifyOtp: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isVerifying.value = false;
    }
  }

  Future<void> handleResendOtp() async {
    if (timerSeconds.value > 0) {
      return;
    }
    
    if (emailController.text.trim().isEmpty) {
      showCustomSnackBar("Email is required to resend OTP", isError: true);
      return;
    }

    try {
      Map<String, String> body = {
        "email": emailController.text.trim()
      };

      String endpoint = isForgetPasswordFlow.value 
          ? ApiUrl.forgotPassword 
          : ApiUrl.resendOtp;

      var response = await ApiClient.postData(
        endpoint,
        jsonEncode(body),
      );

      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse?['message'] ?? "OTP resent successfully";
        showCustomSnackBar(successMsg, isError: false);
        
        // Restart the timer
        startResendTimer();
      } else {
        String errorMsg = jsonResponse?['message'] ?? "Failed to resend OTP";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error in handleResendOtp: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    }
  }

  Future<void> handleForgotPassword() async {
    if (emailController.text.trim().isEmpty) {
      showCustomSnackBar("Email cannot be empty", isError: true);
      return;
    }

    isForgetPasswordFlow.value = true;
    isSendingForgotOtp.value = true;

    try {
      Map<String, String> body = {
        "email": emailController.text.trim()
      };

      var response = await ApiClient.postData(
        ApiUrl.forgotPassword,
        jsonEncode(body),
      );

      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse?['message'] ?? "OTP sent to email";
        showCustomSnackBar(successMsg, isError: false);
        
        startResendTimer();
        goToVerifyOtp();
      } else {
        String errorMsg = jsonResponse?['message'] ?? "Request failed";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error in handleForgotPassword: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isSendingForgotOtp.value = false;
    }
  }

  Future<void> handleUpdatePassword() async {
    if (passwordController.text.trim().isEmpty || confirmPasswordController.text.trim().isEmpty) {
      showCustomSnackBar("Passwords cannot be empty", isError: true);
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      showCustomSnackBar("Passwords do not match", isError: true);
      return;
    }

    isResettingPassword.value = true;

    try {
      Map<String, String> body = {
        "newPassword": passwordController.text,
        "confirmPassword": confirmPasswordController.text,
        "email": emailController.text.trim()
      };

      var response = await ApiClient.postData(
        ApiUrl.resetPassword,
        jsonEncode(body),
      );

      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse?['message'] ?? "Password updated successfully";
        showCustomSnackBar(successMsg, isError: false);
        
        returnToLogin();
      } else {
        String errorMsg = jsonResponse?['message'] ?? "Failed to update password";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error in handleUpdatePassword: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isResettingPassword.value = false;
    }
  }

  Future<void> logout() async {
    await TokenManager.clearTokens();
    Get.offAllNamed(AppRoutes.authScreen);
  }
}
