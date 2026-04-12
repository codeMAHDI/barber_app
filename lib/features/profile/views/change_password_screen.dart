import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import '../view_models/profile_controller.dart';
import '../widgets/password_field_widget.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.changePassword,
        leftIcon: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 32.h),

            // Form Fields
            PasswordFieldWidget(
              label: AppStrings.currentPassword,
              hint: "********",
              controller: controller.currentPasswordController,
            ),
            SizedBox(height: 24.h),

            PasswordFieldWidget(
              label: AppStrings.newPasswordProfile,
              hint: "********",
              controller: controller.newPasswordController,
            ),
            SizedBox(height: 24.h),

            PasswordFieldWidget(
              label: AppStrings.confirmPasswordProfile,
              hint: "********",
              controller: controller.confirmPasswordController,
            ),
            SizedBox(height: 48.h),

            // Update Password Button
            Obx(() => CustomButton(
              title: controller.isChangingPassword.value ? "Updating..." : AppStrings.updatePassword,
              fillColor: AppColors.red,
              textColor: AppColors.white,
              borderRadius: 8.r,
              onTap: controller.isChangingPassword.value ? () {} : controller.updatePassword,
            )),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
