import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import '../view_models/profile_controller.dart';
import '../widgets/settings_item_widget.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.accountSettingsTitle,
        leftIcon: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          children: [
            SizedBox(height: 24.h),

            SettingsItemWidget(
              title: AppStrings.changePassword,
              onTap: controller.navigateToChangePassword,
            ),
            SettingsItemWidget(
              title: AppStrings.termsOfServices,
              onTap: controller.navigateToTerms,
            ),
            SettingsItemWidget(
              title: AppStrings.privacyPolicy,
              onTap: controller.navigateToPrivacyPolicy,
            ),
            SettingsItemWidget(
              title: AppStrings.aboutUs,
              onTap: controller.navigateToAboutUs,
            ),

            // Delete Account
            SettingsItemWidget(
              title: AppStrings.deleteAccount,
              isDestructive: true,
              onTap: controller.showDeleteAccountDialog,
            ),
          ],
        ),
      ),
    );
  }
}
