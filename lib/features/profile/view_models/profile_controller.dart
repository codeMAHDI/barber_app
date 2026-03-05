import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';

class ProfileController extends GetxController {
  void navigateToEditProfile() {
    Get.toNamed(AppRoutes.editProfileScreen);
  }

  void navigateToAccountSettings() {
    Get.toNamed(AppRoutes.accountSettingsScreen);
  }

  void navigateToChangePassword() {
    Get.toNamed(AppRoutes.changePasswordScreen);
  }

  void navigateToTerms() {
    Get.toNamed(AppRoutes.termsOfConditionsScreen);
  }

  void logout() {
    // Implement logout logic here
    Get.offAllNamed(
        AppRoutes.authScreen); // assuming auth screen is where users login
  }

  void saveProfile() {
    // Implement save logic here
    Get.back();
    Get.snackbar("Success", "Profile updated successfully");
  }

  void updatePassword() {
    // Implement password update logic here
    Get.back();
    Get.snackbar("Success", "Password updated successfully");
  }
}
