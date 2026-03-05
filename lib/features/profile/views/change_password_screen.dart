import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/global_widgets/custom_text_field/custom_text_field.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import '../view_models/profile_controller.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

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
          text: AppStrings.changePassword,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.red,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 32.h),

            // Form Fields
            _buildPasswordField(AppStrings.currentPassword, "********"),
            SizedBox(height: 24.h),

            _buildPasswordField(AppStrings.newPasswordProfile, "********"),
            SizedBox(height: 24.h),

            _buildPasswordField(AppStrings.confirmPasswordProfile, "********"),
            SizedBox(height: 48.h),

            // Update Password Button
            CustomButton(
              title: AppStrings.updatePassword,
              fillColor: AppColors.red,
              textColor: AppColors.white,
              borderRadius: 8.r,
              onTap: controller.updatePassword,
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: label,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.black_03,
        ),
        SizedBox(height: 8.h),
        CustomTextField(
          hintText: hint,
          fillColor: AppColors.white,
          isPassword: true,
        ),
      ],
    );
  }
}
