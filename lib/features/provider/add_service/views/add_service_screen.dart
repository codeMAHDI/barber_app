import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/global_widgets/custom_text_field/custom_text_field.dart';

import '../view_models/add_service_controller.dart';

class AddServiceScreen extends StatelessWidget {
  const AddServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensuring controller is available, putting it here so it persists through the flow
    final controller = Get.put(AddServiceController());

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.addService,
        titleColor: AppColors.black_03,
        leftIcon: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Content
            CustomText(
              text: AppStrings.serviceDetails,
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: AppColors.black_03,
            ),
            SizedBox(height: 8.h),
            CustomText(
              text: AppStrings.defineSpecifics,
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.greyShade,
            ),
            SizedBox(height: 32.h),

            // Main Form Container
            Container(
              padding: EdgeInsets.all(24.r),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(36.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle(AppStrings.serviceNameAllCaps),
                  CustomTextField(
                    textEditingController: controller.serviceNameController,
                    hintText: AppStrings.serviceNameHint,
                    isDens: true,
                    fillColor: Colors.transparent,
                    fieldBorderColor: Colors.transparent,
                    // Bottom border only
                  ),
                  Divider(color: AppColors.black_03, thickness: 1),
                  _buildSubText(AppStrings.serviceNameSub),
                  SizedBox(height: 24.h),

                  _buildSectionTitle(AppStrings.priceAllCaps),
                  CustomTextField(
                    textEditingController: controller.priceController,
                    hintText: AppStrings.priceHint,
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(12.r),
                      child: Text("\$",
                          style: TextStyle(
                              color: AppColors.red,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold)),
                    ),
                    isDens: true,
                    fillColor: Colors.transparent,
                    fieldBorderColor: Colors.transparent,
                    keyboardType: TextInputType.number,
                  ),
                  Divider(color: AppColors.gery2.withAlpha(50), thickness: 1),
                  _buildSubText(AppStrings.priceSub),
                  SizedBox(height: 24.h),

                  _buildSectionTitle(AppStrings.durationAllCaps),
                  CustomTextField(
                    textEditingController: controller.durationController,
                    hintText: AppStrings.durationHint,
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(top: 14.h, right: 14.w),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 12.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF9F9FB),
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: CustomText(
                          text: AppStrings.durationUnit,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    isDens: true,
                    fillColor: Colors.transparent,
                    fieldBorderColor: Colors.transparent,
                    keyboardType: TextInputType.number,
                  ),
                  Divider(color: AppColors.gery2.withAlpha(50), thickness: 1),
                  _buildSubText(AppStrings.durationSub),
                  SizedBox(height: 24.h),

                  _buildSectionTitle(AppStrings.coverImage),
                  SizedBox(height: 12.h),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 32.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9F9F9),
                      borderRadius: BorderRadius.circular(24.r),
                      border: Border.all(
                        color: AppColors.gery2.withAlpha(50),
                        style: BorderStyle
                            .solid, // Using solid as dotted might require extra package
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.image,
                            color: AppColors.black_03, size: 32.sp),
                        SizedBox(height: 12.h),
                        CustomText(
                          text: AppStrings.uploadHighResPreview,
                          fontSize: 12,
                          color: AppColors.greyShade,
                        )
                      ],
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // Save and Continue Button
                  CustomButton(
                    onTap: controller.onSaveAndContinue,
                    title: AppStrings.saveAndContinue,
                    fillColor: AppColors.red,
                    textColor: AppColors.white,
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // Informational box
            Container(
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0EB),
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: AppColors.red, size: 20.sp),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        text: AppStrings.luxuryClientsValueTransparency,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.greyShade,
                          height: 1.5,
                        ),
                        children: [
                          TextSpan(
                            text: "40%",
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.red,
                            ),
                          ),
                          TextSpan(text: "."),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return CustomText(
      text: title,
      fontSize: 12,
      fontWeight: FontWeight.bold,
      color: AppColors.black_03,

    );
  }

  Widget _buildSubText(String text) {
    return Padding(
      padding: EdgeInsets.only(top: 8.h),
      child: CustomText(
        text: text,
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: AppColors.greyShade,
      ),
    );
  }
}
