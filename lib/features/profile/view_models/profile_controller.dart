import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import 'package:barber_app/global_widgets/confirmation_dialog/confirmation_dialog.dart';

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

  void navigateToPrivacyPolicy() {
    Get.toNamed(AppRoutes.privacyPolicyScreen);
  }

  void navigateToAboutUs() {
    Get.toNamed(AppRoutes.aboutUsScreen);
  }

  /// Shows logout confirmation dialog
  void showLogoutDialog() {
    ConfirmationDialog.show(
      title: "Do you want to Log out?",
      onYes: () {
        Get.offAllNamed(AppRoutes.authScreen);
      },
    );
  }

  /// Shows delete account confirmation dialog
  void showDeleteAccountDialog() {
    ConfirmationDialog.show(
      title: "Confirm deleting your account?",
      onYes: () {
        // Implement delete account API call here
        Get.offAllNamed(AppRoutes.authScreen);
      },
    );
  }

  void saveProfile() {
    Get.back();
    Get.snackbar("Success", "Profile updated successfully");
  }

  void updatePassword() {
    Get.back();
    Get.snackbar("Success", "Password updated successfully");
  }
}
