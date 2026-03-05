import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/global_widgets/custom_text_field/custom_text_field.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_images/app_images.dart';
import '../view_models/profile_controller.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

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
          text: AppStrings.editProfile,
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

            // Avatar
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50.r,
                    backgroundImage: AssetImage(AppImages.imgPng),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(4.r),
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Container(
                        padding: EdgeInsets.all(6.r),
                        decoration: BoxDecoration(
                          color: AppColors.red.withAlpha(
                              50), // Based on design, looks reddish background with red camera
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.camera_alt,
                            color: AppColors.red, size: 16.sp),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12.h),
            CustomText(
              text: AppStrings.tapToChangePhoto,
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.black_03,
            ),
            SizedBox(height: 40.h),

            // Form Fields
            _buildField(
              label: AppStrings.name,
              hint: "John smith",
            ),
            SizedBox(height: 16.h),
            _buildField(
              label: AppStrings.dateOfBirth,
              hint: "28/11/1997",
            ),
            SizedBox(height: 16.h),
            _buildField(
              label: AppStrings.country,
              hint: "United States",
            ),
            SizedBox(height: 16.h),
            _buildField(
              label: AppStrings.phoneNumber,
              hint: "+1234567890",
            ),
            SizedBox(height: 40.h),

            // Save Button
            CustomButton(
              title: AppStrings.save,
              fillColor: AppColors.red,
              textColor: AppColors.white,
              borderRadius: 8.r,
              onTap: controller.saveProfile,
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  Widget _buildField({required String label, required String hint}) {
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
        ),
      ],
    );
  }
}
