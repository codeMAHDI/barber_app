import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';

import '../view_models/add_service_controller.dart';

class SeatCapacityScreen extends StatelessWidget {
  const SeatCapacityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AddServiceController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      appBar: CustomRoyelAppbar(
        leftIcon: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          children: [
            // Icon
            Container(
              padding: EdgeInsets.all(24.r),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0EB),
                shape:
                    BoxShape.circle, // Approximating the squircle with a circle
                borderRadius: null,
              ),
              child: Icon(Icons.people, color: AppColors.red, size: 40.sp),
            ),
            SizedBox(height: 24.h),

            // Titles
            CustomText(
              text: AppStrings.defineYourCapacity,
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: AppColors.black_03,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12.h),
            CustomText(
              text: AppStrings.howManyBookingsCanYouAccept,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.greyShade,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 48.h),

            // Capacity Selector
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(50.r),
                border: Border.all(color: AppColors.gery2.withAlpha(50)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Minus Button
                  GestureDetector(
                    onTap: controller.decreaseCapacity,
                    child: Container(
                      width: 60.w,
                      height: 60.w,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                              color: AppColors.black_80,
                              blurRadius: 10,
                              offset: Offset(0, 4)),
                        ],
                      ),
                      child:
                          Icon(Icons.remove, color: AppColors.red, size: 28.sp),
                    ),
                  ),

                  // Value
                  Column(
                    children: [
                      Obx(() => CustomText(
                            text: controller.capacity.value.toString(),
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: AppColors.black_03,
                          )),
                      CustomText(
                        text: AppStrings.seats,
                        fontSize: 12,
                        color: AppColors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),

                  // Plus Button
                  GestureDetector(
                    onTap: controller.increaseCapacity,
                    child: Container(
                      width: 60.w,
                      height: 60.w,
                      decoration: BoxDecoration(
                        color: AppColors.red,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                              color: AppColors.red.withAlpha(100),
                              blurRadius: 10,
                              offset: Offset(0, 4)),
                        ],
                      ),
                      child:
                          Icon(Icons.add, color: AppColors.white, size: 28.sp),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),

            // Info Box
            Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0EB),
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 2.h),
                    child: Icon(Icons.info_outline,
                        color: AppColors.red, size: 20.sp),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: CustomText(
                      text: AppStrings.settingCapacityHelpsYouManageFlow,
                      fontSize: 14,
                      color: AppColors.greyShade,
                      fontWeight: FontWeight.w400,
                      maxLines: 3,
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // Confirm Button
            CustomButton(
              onTap: controller.onConfirmCapacity,
              title: AppStrings.confirmCapacity,
              fillColor: AppColors.red,
              textColor: AppColors.white,
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
