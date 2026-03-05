import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_text_field/custom_text_field.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import '../view_models/build_profile_controller.dart';

class BuildProfileScreen extends StatelessWidget {
  const BuildProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BuildProfileController());

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F9FB),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Get.back(),
        ),
        title: CustomText(
          text: AppStrings.buildYourProfile,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.black_03,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Red line under app bar
            Container(
              height: 3.h,
              decoration: BoxDecoration(
                color: AppColors.red,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 16.h),

            // Subtitle
            Center(
              child: CustomText(
                text: AppStrings.buildProfileDesc,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.greyShade,
                textAlign: TextAlign.center,
                maxLines: 3,
              ),
            ),
            SizedBox(height: 32.h),

            // Upload Logo
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 120.w,
                    height: 120.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.red.withAlpha(80),
                        width: 2,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.camera_alt_outlined,
                            color: AppColors.red, size: 32.sp),
                        SizedBox(height: 4.h),
                        CustomText(
                          text: AppStrings.uploadLogo,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: AppColors.greyShade,
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(6.r),
                      decoration: const BoxDecoration(
                        color: AppColors.red,
                        shape: BoxShape.circle,
                      ),
                      child:
                          Icon(Icons.edit, color: AppColors.white, size: 14.sp),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),

            // Shop / Business Name
            CustomText(
              text: AppStrings.shopBusinessName,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.gery2,
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              hintText: AppStrings.shopBusinessHint,
              fillColor: AppColors.white,
            ),
            SizedBox(height: 24.h),

            // Category
            CustomText(
              text: AppStrings.category,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.gery2,
            ),
            SizedBox(height: 12.h),
            Obx(() => SizedBox(
                  height: 40.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.categories.length,
                    separatorBuilder: (_, __) => SizedBox(width: 10.w),
                    itemBuilder: (context, index) {
                      final cat = controller.categories[index];
                      final isSelected =
                          controller.selectedCategory.value == cat;
                      return GestureDetector(
                        onTap: () => controller.selectCategory(cat),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 8.h),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.red : AppColors.white,
                            borderRadius: BorderRadius.circular(24.r),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.red
                                  : AppColors.gery2.withAlpha(80),
                            ),
                          ),
                          child: Center(
                            child: CustomText(
                              text: cat,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: isSelected
                                  ? AppColors.white
                                  : AppColors.black_03,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                )),
            SizedBox(height: 24.h),

            // City
            CustomText(
              text: AppStrings.city,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.gery2,
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              hintText: AppStrings.searchYourCity,
              fillColor: AppColors.white,
              prefixIcon: Padding(
                padding: EdgeInsets.all(12.r),
                child: Icon(Icons.location_on_outlined,
                    color: AppColors.red, size: 20.sp),
              ),
            ),
            SizedBox(height: 24.h),

            // Short About Description
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: AppStrings.shortAboutDescription,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.gery2,
                ),
                Obx(() => CustomText(
                      text: "${controller.descCharCount.value} / 150",
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.gery2,
                    )),
              ],
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              hintText: AppStrings.aboutDescHint,
              fillColor: AppColors.white,
              maxLines: 4,
              maxLength: 150,
              onChanged: controller.onDescriptionChanged,
            ),
            SizedBox(height: 32.h),

            // Complete Setup Button
            GestureDetector(
              onTap: controller.completeSetup,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                decoration: BoxDecoration(
                  color: AppColors.red,
                  borderRadius: BorderRadius.circular(24.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(
                      text: AppStrings.completeSetup,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                    SizedBox(width: 8.w),
                    Icon(Icons.arrow_forward,
                        color: AppColors.white, size: 20.sp),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),

            // Bottom hint
            Center(
              child: CustomText(
                text: AppStrings.youCanChangeTheseDetails,
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: AppColors.gery2,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
