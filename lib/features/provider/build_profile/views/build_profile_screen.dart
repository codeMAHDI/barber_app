import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'dart:io';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_text_field/custom_text_field.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import '../view_models/build_profile_controller.dart';

class BuildProfileScreen extends StatelessWidget {
  const BuildProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BuildProfileController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.buildYourProfile,
        leftIcon: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                  Obx(() => Container(
                    width: 130.w,
                    height: 130.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: controller.selectedImage.value == null ? Border.all(
                        color: AppColors.red.withAlpha(80),
                        width: 2,
                        style: BorderStyle.solid,
                      ) : null,
                      image: controller.selectedImage.value != null ? DecorationImage(
                        image: FileImage(controller.selectedImage.value!),
                        fit: BoxFit.cover,
                      ) : null,
                    ),
                    child: controller.selectedImage.value == null ? Column(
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
                    ) : null,
                  )),
                  Positioned(
                    bottom: 5,
                    right: 5,
                    child: GestureDetector(
                      onTap: controller.pickImage,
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
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),

            // Shop / Business Name
            CustomText(
              text: AppStrings.shopBusinessName,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.gery2,
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              textEditingController: controller.shopOrBusinessNameController,
              hintStyle: TextStyle(color: AppColors.gery2, fontSize: 16),
              hintText: AppStrings.shopBusinessHint,
              fillColor: AppColors.white,
            ),
            SizedBox(height: 24.h),

            // Category
            CustomText(
              text: AppStrings.category,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.gery2,
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              textEditingController: controller.categoryController,
              hintStyle: TextStyle(color: AppColors.gery2, fontSize: 16),
              hintText: "E.g. Barber, Spa, Fashion",
              fillColor: AppColors.white,
            ),
            SizedBox(height: 24.h),

            // City
            CustomText(
              text: AppStrings.city,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.gery2,
            ),
            SizedBox(height: 8.h),
            Autocomplete<Map<String, dynamic>>(
              optionsBuilder: (TextEditingValue textEditingValue) async {
                return await controller.getSuggestions(textEditingValue.text);
              },
              displayStringForOption: (Map<String, dynamic> option) => option['description'],
              onSelected: (Map<String, dynamic> selection) {
                FocusScope.of(context).unfocus();
                controller.locationController.text = selection['description'];
                controller.getPlaceDetails(selection['place_id'], selection['description']);
              },
              fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                return CustomTextField(
                  textEditingController: textEditingController,
                  focusNode: focusNode,
                  hintStyle: TextStyle(color: AppColors.gery2, fontSize: 16),
                  hintText: AppStrings.searchYourCity,
                  fillColor: AppColors.white,
                  onChanged: (val) {
                    controller.locationController.text = val;
                  },
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: Icon(Icons.location_on_outlined, color: AppColors.red, size: 24.sp),
                  ),
                );
              },
              optionsViewBuilder: (context, onSelected, options) {
                return Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: EdgeInsets.only(top: 8.h),
                    child: Material(
                      elevation: 8.0,
                      shadowColor: AppColors.black.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16.r),
                      color: AppColors.white,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: 250.h,
                          maxWidth: MediaQuery.of(context).size.width - 48.w,
                        ),
                        child: ListView.separated(
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          shrinkWrap: true,
                          itemCount: options.length,
                          separatorBuilder: (context, index) => Divider(height: 1, color: AppColors.gery2.withOpacity(0.2)),
                          itemBuilder: (BuildContext context, int index) {
                            final option = options.elementAt(index);
                            return InkWell(
                              onTap: () {
                                onSelected(option);
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                                child: Row(
                                  children: [
                                    Icon(Icons.location_on_outlined, color: index == 0 ? AppColors.red : AppColors.gery2, size: 24.sp),
                                    SizedBox(width: 12.w),
                                    Expanded(
                                      child: Text(
                                        option['description'],
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          color: AppColors.blackShade,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 12.h),
            Obx(() {
              if (controller.latitude.value.isEmpty) return const SizedBox();
              return Container(
                margin: EdgeInsets.only(top: 8.h),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.gery2.withOpacity(0.2)),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Rating
                    Row(
                      children: [
                        Icon(Icons.star_rounded, color: Colors.amber, size: 32.sp),
                        SizedBox(width: 8.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(text: controller.avgRating.value, fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.blackShade),
                            CustomText(text: "Google Rating", fontSize: 12, color: AppColors.gery2),
                          ],
                        ),
                      ],
                    ),
                    
                    Container(height: 40.h, width: 1, color: AppColors.gery2.withOpacity(0.3)),
                    
                    // Reviews
                    Row(
                      children: [
                        Icon(Icons.rate_review_rounded, color: AppColors.red, size: 28.sp),
                        SizedBox(width: 8.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(text: controller.totalReviews.value, fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.blackShade),
                            CustomText(text: "Total Reviews", fontSize: 12, color: AppColors.gery2),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
            SizedBox(height: 24.h),

            // Short About Description
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: AppStrings.shortAboutDescription,
                  fontSize: 14,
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
              textEditingController: controller.descriptionController,
              hintStyle: TextStyle(color: AppColors.gery2, fontSize:16 ),
              hintText: AppStrings.aboutDescHint,
              fillColor: AppColors.white,
              maxLines: 4,
              maxLength: 150,
              onChanged: controller.onDescriptionChanged,
            ),
            SizedBox(height: 32.h),

            // Complete Setup Button
            Obx(() => GestureDetector(
              onTap: controller.isSubmitting.value ? null : controller.completeSetup,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                decoration: BoxDecoration(
                  color: AppColors.red,
                  borderRadius: BorderRadius.circular(24.r),
                ),
                child: controller.isSubmitting.value
                    ? Center(
                        child: SizedBox(
                          height: 24.h,
                          width: 24.h,
                          child: CircularProgressIndicator(color: AppColors.white, strokeWidth: 3),
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            text: AppStrings.completeSetup,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.white,
                          ),
                          SizedBox(width: 8.w),
                          Icon(Icons.arrow_forward,
                              color: AppColors.white, size: 20.sp),
                        ],
                      ),
              ),
            )),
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
