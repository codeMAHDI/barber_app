import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_images/app_images.dart';
import '../view_models/profile_controller.dart';
import '../widgets/profile_field_widget.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.editProfile,
        leftIcon: true,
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
                  Container(
                    width: 100.w,
                    height: 100.h,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage(AppImages.imgPng),
                        fit: BoxFit.cover,
                      ),
                    ),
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
                          color: AppColors.red.withAlpha(50),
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
            ProfileFieldWidget(
              label: AppStrings.name,
              hint: "John smith",
            ),
            SizedBox(height: 16.h),
            ProfileFieldWidget(
              label: AppStrings.dateOfBirth,
              hint: "28/11/1997",
            ),
            SizedBox(height: 16.h),
            ProfileFieldWidget(
              label: AppStrings.country,
              hint: "United States",
            ),
            SizedBox(height: 16.h),
            ProfileFieldWidget(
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
}
