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
import '../widgets/section_title_widget.dart';
import '../widgets/sub_text_widget.dart';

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
              fontSize: 30,
              fontWeight: FontWeight.w900,
              color: AppColors.black_03,
            ),
            SizedBox(height: 8.h),
            CustomText(
              text: AppStrings.defineSpecifics,
              fontSize: 16,
              maxLines: 5,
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
                  SectionTitleWidget(title: AppStrings.serviceNameAllCaps),
                  CustomTextField(
                    hintStyle: TextStyle(color: AppColors.gery2, fontSize: 14),
                    textEditingController: controller.serviceNameController,
                    hintText: AppStrings.serviceNameHint,
                    isDens: true,
                    fillColor: Colors.transparent,
                    fieldBorderColor: Colors.transparent,
                  ),
                  Divider(color: AppColors.black_03, thickness: 1),
                  SubTextWidget(text: AppStrings.serviceNameSub),
                  SizedBox(height: 24.h),

                  SectionTitleWidget(title: AppStrings.priceAllCaps),
                  CustomTextField(
                    textEditingController: controller.priceController,
                    hintText: AppStrings.priceHint,
                    hintStyle: TextStyle(color: AppColors.gery2, fontSize: 20),
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(12.r),
                      child: Text("\$",
                          style: TextStyle(
                              color: AppColors.red,
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold)),
                    ),
                    isDens: true,
                    fillColor: Colors.transparent,
                    fieldBorderColor: Colors.transparent,
                    keyboardType: TextInputType.number,
                  ),
                  Divider(color: AppColors.gery2.withAlpha(50), thickness: 1),
                  SubTextWidget(text: AppStrings.priceSub),
                  SizedBox(height: 24.h),

                  SectionTitleWidget(title: AppStrings.durationAllCaps),
                  CustomTextField(
                    textEditingController: controller.durationController,
                    hintText: AppStrings.durationHint,
                    hintStyle: TextStyle(
                        color: AppColors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(top: 14.h, right: 14.w),
                      child: CustomText(
                        text: AppStrings.durationUnit,
                        fontSize: 14,
                        color: AppColors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    isDens: true,
                    fillColor: Colors.transparent,
                    fieldBorderColor: Colors.transparent,
                    keyboardType: TextInputType.number,
                  ),
                  Divider(color: AppColors.gery2.withAlpha(50), thickness: 1),
                  SubTextWidget(text: AppStrings.durationSub),
                  SizedBox(height: 24.h),

                  SectionTitleWidget(title: AppStrings.coverImage),
                  SizedBox(height: 12.h),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 32.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9F9F9),
                      borderRadius: BorderRadius.circular(27.r),
                      border: Border.all(
                        color: AppColors.gery2.withAlpha(50),
                        style: BorderStyle.solid,
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.image_outlined,
                            color: AppColors.black_03, size: 40.sp),
                        SizedBox(height: 12.h),
                        CustomText(
                          text: AppStrings.uploadHighResPreview,
                          fontSize: 14,
                          color: AppColors.greyShade,
                        )
                      ],
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // Save and Continue Button
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.red.withAlpha(80),
                          blurRadius: 20,
                          spreadRadius: 2,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: CustomButton(
                      onTap: controller.onSaveAndContinue,
                      title: AppStrings.saveAndContinue,
                      fillColor: AppColors.red,
                      textColor: AppColors.white,
                      borderRadius: 100,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // Informational box
            Container(
              height: 100,
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0EB),
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: AppColors.red, size: 25.sp),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        text: AppStrings.luxuryClientsValueTransparency,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.greyShade,
                          height: 1.7,
                        ),
                        children: [
                          TextSpan(
                            text: "40%",
                            style: TextStyle(
                              fontSize: 14.sp,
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
}
