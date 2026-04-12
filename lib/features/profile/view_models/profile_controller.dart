import 'dart:convert';
import 'package:get/get.dart';
import 'package:flutter/foundation.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import 'package:barber_app/global_widgets/confirmation_dialog/confirmation_dialog.dart';
import 'package:barber_app/data/api/api_client.dart';
import 'package:barber_app/data/api/api_url.dart';
import 'package:barber_app/features/profile/models/profile_model.dart';
import 'package:barber_app/utils/helper/ToastMsg/toast_message.dart';
import 'package:barber_app/utils/helper/token_manager/token_manager.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:flutter/material.dart';

class ProfileController extends GetxController {
  // 1. Variables
  RxBool isLoading = false.obs;
  RxBool isLoggingOut = false.obs;
  RxBool isDeletingAccount = false.obs;
  RxBool isSubmitting = false.obs;
  RxBool isLoadingLegalDoc = false.obs;
  Rxn<ProfileModel> profileData = Rxn<ProfileModel>(); // For Single Object (Nullable)
  RxString legalDocContent = "".obs;

  TextEditingController nameController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  Rxn<File> selectedImage = Rxn<File>();

  // Change Password Variables
  TextEditingController currentPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  RxBool isChangingPassword = false.obs;

  @override
  void dispose() {
    nameController.dispose();
    dateOfBirthController.dispose();
    countryController.dispose();
    phoneController.dispose();
    
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    
    super.dispose();
  }

  @override
  void onInit() {
    getProfileData();
    super.onInit();
  }

  // ========================================================================
  //                        GET PROFILE INFO API
  // ========================================================================
  Future<void> getProfileData() async {
    // [Step 1] Loading Start
    isLoading.value = true;
    
    try {
      // [Step 2] API Call
      var response = await ApiClient.getData(ApiUrl.myProfile);

      // [Step 3] Universal Decoding (Safe for String or Map)
      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      // [Step 4] Status Check
      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        
        // [Step 5] Data Parsing
        var data = jsonResponse['data'];
        
        if (data != null) {
          // Case A: Single Object
          profileData.value = ProfileModel.fromJson(data);
        }
        
      } else {
        // [Step 6] API Error Handling
        String errorMessage = jsonResponse['message'] ?? "Failed to load data";
        showCustomSnackBar(errorMessage, isError: true);
      }

    } catch (e) {
      // [Step 7] Exception Handling
      debugPrint("Error in getProfileData: $e");
      showCustomSnackBar("Something went wrong!", isError: true);
    } finally {
      // [Step 8] Stop Loading (Must be in finally)
      isLoading.value = false;
    }
  }

  void navigateToEditProfile() {
    nameController.text = profileData.value?.userName ?? "";
    dateOfBirthController.text = profileData.value?.dateOfBirth ?? "";
    countryController.text = profileData.value?.country ?? "";
    phoneController.text = profileData.value?.phone ?? "";
    selectedImage.value = null;
    Get.toNamed(AppRoutes.editProfileScreen);
  }

  void navigateToAccountSettings() {
    Get.toNamed(AppRoutes.accountSettingsScreen);
  }

  void navigateToChangePassword() {
    currentPasswordController.clear();
    newPasswordController.clear();
    confirmPasswordController.clear();
    Get.toNamed(AppRoutes.changePasswordScreen);
  }

  void navigateToTerms() {
    getLegalDocData(ApiUrl.termsAndCondition);
    Get.toNamed(AppRoutes.termsOfConditionsScreen);
  }

  void navigateToPrivacyPolicy() {
    getLegalDocData(ApiUrl.privacyPolicy);
    Get.toNamed(AppRoutes.privacyPolicyScreen);
  }

  void navigateToAboutUs() {
    getLegalDocData(ApiUrl.aboutUs);
    Get.toNamed(AppRoutes.aboutUsScreen);
  }

  // ========================================================================
  //                        GET LEGAL DOCUMENTS API
  // ========================================================================
  Future<void> getLegalDocData(String endpoint) async {
    isLoadingLegalDoc.value = true;
    legalDocContent.value = "";
    
    try {
      var response = await ApiClient.getData(endpoint);
      var jsonResponse = response.body is String ? jsonDecode(response.body) : response.body;

      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        var data = jsonResponse['data'];
        if (data != null && data.isNotEmpty) {
          legalDocContent.value = data[0]['description'] ?? "No content available";
        }
      } else {
        String errorMsg = jsonResponse['message'] ?? "Failed to load document";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error fetching legal doc: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isLoadingLegalDoc.value = false;
    }
  }

  /// Shows logout confirmation dialog
  void showLogoutDialog() {
    ConfirmationDialog.show(
      title: "Do you want to Log out?",
      onYes: () {
        Get.back(); // close the dialog
        logoutUser();
      },
    );
  }

  // ========================================================================
  //                              LOGOUT API
  // ========================================================================
  Future<void> logoutUser() async {
    // [Step 1] Loading Start
    isLoggingOut.value = true;

    try {
      // [Step 2] Prepare Request Body
      Map<String, String> body = {
        "email": profileData.value?.email ?? "host@gmail.com",
        "password": "123456"
      };

      // [Step 3] API Call
      var response = await ApiClient.postData(
        ApiUrl.logout, 
        jsonEncode(body), 
        headers: {'Content-Type': 'application/json'} 
      );

      // [Step 4] Universal Decoding
      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      // [Step 5] Status Check
      if (response.statusCode == 200 || response.statusCode == 201) {
        // [Step 6] Success Logic
        String successMsg = jsonResponse['message'] ?? "Logged out successfully";
        showCustomSnackBar(successMsg, isError: false);
        
        await TokenManager.clearTokens();
        Get.offAllNamed(AppRoutes.selectRoleScreen);
      } else {
        // [Step 7] API Error Handling
        String errorMsg = jsonResponse['message'] ?? "Logout failed";
        showCustomSnackBar(errorMsg, isError: true);
      }

    } catch (e) {
      // [Step 8] Exception Handling
      debugPrint("Error in logoutUser: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      // [Step 9] Stop Loading
      isLoggingOut.value = false;
    }
  }

  /// Shows delete account confirmation dialog
  void showDeleteAccountDialog() {
    ConfirmationDialog.show(
      title: "Confirm deleting your account?",
      onYes: () {
        Get.back();
        deleteAccount();
      },
    );
  }

  // ========================================================================
  //                          DELETE ACCOUNT API
  // ========================================================================
  Future<void> deleteAccount() async {
    isDeletingAccount.value = true;

    try {
      var response = await ApiClient.deleteData(ApiUrl.deleteAccount);

      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse['message'] ?? "Account deleted successfully";
        showCustomSnackBar(successMsg, isError: false);
        
        await TokenManager.clearTokens();
        Get.offAllNamed(AppRoutes.selectRoleScreen);
      } else {
        String errorMsg = jsonResponse['message'] ?? "Failed to delete account";
        showCustomSnackBar(errorMsg, isError: true);
      }

    } catch (e) {
      debugPrint("Error in deleteAccount: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isDeletingAccount.value = false;
    }
  }

  void saveProfile() {
    updateProfileData();
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  // ========================================================================
  //                          UPDATE PROFILE API
  // ========================================================================
  Future<void> updateProfileData() async {
    isSubmitting.value = true;
    try {
      Map<String, String> body = {
        "userName": nameController.text.trim(),
        "phone": phoneController.text.trim(),
        "dateOfBirth": dateOfBirthController.text.trim(),
        "country": countryController.text.trim(),
      };

      dynamic response;
      if (selectedImage.value != null) {
        response = await ApiClient.patchMultipartData(
          ApiUrl.updateProfile, 
          body, 
          multipartBody: [MultipartBody("image", selectedImage.value!)]
        );
      } else {
        response = await ApiClient.patchData(
          ApiUrl.updateProfile, 
          jsonEncode(body)
        );
      }

      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse['message'] ?? "Profile updated successfully";
        showCustomSnackBar(successMsg, isError: false);
        
        getProfileData(); // Refresh UI profile
        Get.back();
      } else {
        String errorMsg = jsonResponse['message'] ?? "Update failed";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error in updateProfileData: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isSubmitting.value = false;
    }
  }

  // ========================================================================
  //                         UPDATE PASSWORD API
  // ========================================================================
  Future<void> updatePassword() async {
    // Input validation
    if (currentPasswordController.text.trim().isEmpty || 
        newPasswordController.text.trim().isEmpty || 
        confirmPasswordController.text.trim().isEmpty) {
      showCustomSnackBar("All fields are required", isError: true);
      return;
    }
    
    if (newPasswordController.text != confirmPasswordController.text) {
      showCustomSnackBar("New passwords do not match", isError: true);
      return;
    }

    isChangingPassword.value = true;

    try {
      Map<String, String> body = {
        "currentPassword": currentPasswordController.text.trim(),
        "newPassword": newPasswordController.text.trim(),
        "confirmPassword": confirmPasswordController.text.trim(),
      };

      var response = await ApiClient.postData(
        ApiUrl.changePassword, 
        jsonEncode(body)
      );

      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse['message'] ?? "Password updated successfully";
        showCustomSnackBar(successMsg, isError: false);
        
        Get.back(); // Navigate back
      } else {
        String errorMsg = jsonResponse['message'] ?? "Password update failed";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error in updatePassword: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isChangingPassword.value = false;
    }
  }
}
