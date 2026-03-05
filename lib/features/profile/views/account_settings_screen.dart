import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import '../view_models/profile_controller.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Get.back(),
        ),
        title: CustomText(
          text: AppStrings.accountSettingsTitle,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.red,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 24.h),

            _buildSettingsItem(
              title: AppStrings.changePassword,
              onTap: controller.navigateToChangePassword,
            ),
            _buildSettingsItem(
              title: AppStrings.termsOfServices,
              onTap: controller.navigateToTerms,
            ),
            _buildSettingsItem(
              title: AppStrings.privacyPolicy,
              onTap: () {
                // Navigate to Privacy Policy if needed. Maybe same Terms screen with different content.
                Get.snackbar("Notice", "Privacy Policy coming soon");
              },
            ),
            _buildSettingsItem(
              title: AppStrings.aboutUs,
              onTap: () {
                Get.snackbar("Notice", "About Us coming soon");
              },
            ),

            // Delete Account is special
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: CustomText(
                text: AppStrings.deleteAccount,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.red, // Design shows red text
              ),
              onTap: () {
                // Implement delete account confirmation dialog
                Get.snackbar("Notice", "Delete Account triggered");
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsItem({
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: CustomText(
        text: title,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.black_03,
      ),
      trailing:
          Icon(Icons.arrow_forward_ios, color: AppColors.gery2, size: 16.sp),
      onTap: onTap,
    );
  }
}
