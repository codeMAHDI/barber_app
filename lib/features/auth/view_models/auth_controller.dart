import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';

class AuthController extends GetxController {
  RxBool isSignInScreen = true.obs;
  RxString selectedRole = ''.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      selectedRole.value = Get.arguments.toString();
    }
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

  void handleSignIn() {
    if (selectedRole.value == 'customer') {
      Get.offAllNamed(AppRoutes.customerNavBar);
    } else {
      // Provider role - navigate to Build Profile screen
      Get.offAllNamed(AppRoutes.buildProfileScreen);
    }
  }

  void handleCreateAccount() {
    // Return to login screen after creating account
    returnToLogin();
  }

  void handleUpdatePassword() {
    // Return to login screen after updating password
    returnToLogin();
  }
}
