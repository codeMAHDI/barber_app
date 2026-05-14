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
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.addService,
        leftIcon: true,
      ),
      body: Obx(() {
        if (controller.isLoadingBusiness.value) {
          return const Center(child: CircularProgressIndicator(color: AppColors.red));
        }
        return SingleChildScrollView(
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
                    // Premium Business Selector
                    SectionTitleWidget(title: "SELECT BUSINESS"),
                    SizedBox(height: 8.h),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9F9F9),
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(color: AppColors.red.withOpacity(0.3), width: 1.5),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.storefront_outlined, color: AppColors.red, size: 24.sp),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: CustomText(
                              text: controller.selectedBusiness.value?.shopOrBusinessName ?? "No Business Found",
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.black_03,
                            ),
                          ),
                          Icon(Icons.check_circle, color: AppColors.red, size: 20.sp),
                        ],
                      ),
                    ),
                    SizedBox(height: 24.h),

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

                  SectionTitleWidget(title: "SERVICE TYPE"),
                  CustomTextField(
                    hintStyle: TextStyle(color: AppColors.gery2, fontSize: 14),
                    textEditingController: controller.serviceTypeController,
                    hintText: "E.g., Hair Styling",
                    isDens: true,
                    fillColor: Colors.transparent,
                    fieldBorderColor: Colors.transparent,
                  ),
                  Divider(color: AppColors.black_03, thickness: 1),
                  SubTextWidget(text: "Category or type of service provided"),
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
                  Divider(color: AppColors.gery2.withOpacity(0.5), thickness: 1),
                  SubTextWidget(text: AppStrings.priceSub),
                  SizedBox(height: 24.h),

                  SectionTitleWidget(title: AppStrings.durationAllCaps),
                  CustomTextField(
                    textEditingController: controller.durationController,
                    hintText: AppStrings.durationHint,
                    hintStyle: TextStyle(
                        color: AppColors.gery2,
                        fontSize: 16,
                        fontWeight: FontWeight.w400),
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
                  Divider(color: AppColors.gery2.withOpacity(0.5), thickness: 1),
                  SubTextWidget(text: AppStrings.durationSub),
                  SizedBox(height: 24.h),

                  SectionTitleWidget(title: AppStrings.coverImage),
                  SizedBox(height: 12.h),
                  Obx(() {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: controller.pickImages,
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(vertical: 32.h),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF9F9F9),
                              borderRadius: BorderRadius.circular(27.r),
                              border: Border.all(
                                color: AppColors.gery2.withOpacity(0.5),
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
                                  text: controller.serviceImages.isEmpty 
                                      ? AppStrings.uploadHighResPreview 
                                      : "Upload More Images",
                                  fontSize: 14,
                                  color: AppColors.greyShade,
                                )
                              ],
                            ),
                          ),
                        ),
                        if (controller.serviceImages.isNotEmpty) ...[
                          SizedBox(height: 16.h),
                          SizedBox(
                            height: 100.h,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: controller.serviceImages.length,
                              separatorBuilder: (context, index) => SizedBox(width: 12.w),
                              itemBuilder: (context, index) {
                                return Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      height: 100.h,
                                      width: 100.w,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16.r),
                                        image: DecorationImage(
                                          image: FileImage(controller.serviceImages[index]),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: -5,
                                      right: -5,
                                      child: GestureDetector(
                                        onTap: () => controller.removeImage(index),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: AppColors.red,
                                            shape: BoxShape.circle,
                                          ),
                                          padding: EdgeInsets.all(4.r),
                                          child: Icon(Icons.close, color: AppColors.white, size: 16.sp),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          )
                        ]
                      ],
                    );
                  }),

                  SizedBox(height: 32.h),

                  // Save and Continue Button
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.red.withOpacity(0.5),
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
          )
        );
      }),
    );
  }
}
