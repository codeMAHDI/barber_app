import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';

import '../view_models/add_service_controller.dart';
import '../widgets/day_header_widget.dart';
import '../widgets/time_slot_widget.dart';
import '../widgets/add_slot_button_widget.dart';
import '../widgets/quick_action_widget.dart';

class SeatAvailabilityScreen extends StatelessWidget {
  const SeatAvailabilityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AddServiceController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.seatAvailability,
        titleColor: AppColors.black_03,
        leftIcon: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          children: [
            // Today Section
            DayHeaderWidget(day: AppStrings.today, date: "Oct 24"),
            SizedBox(height: 16.h),
            Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: [
                TimeSlotWidget(time: "09:00 AM", isSelected: true),
                TimeSlotWidget(time: "10:30 AM"),
                TimeSlotWidget(time: "01:00 PM"),
                AddSlotButtonWidget(),
              ],
            ),
            SizedBox(height: 32.h),

            // Tomorrow Section
            DayHeaderWidget(day: AppStrings.tomorrow, date: "Oct 25"),
            SizedBox(height: 16.h),

            // Empty state for tomorrow
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(36.r),
              ),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3DADA),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.edit_calendar_rounded,
                        color: AppColors.red, size: 28.sp),
                  ),
                  SizedBox(height: 16.h),
                  CustomText(
                    text: AppStrings.noSlotsAddedYet,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black_03,
                  ),
                  SizedBox(height: 8.h),
                  CustomText(
                    text: AppStrings.providersWithTomorrowSlotsGetMore,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.greyShade,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 24.h),

                  // Add Availability Button
                  GestureDetector(
                    onTap: () {}, // Functionality left empty for UI
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          vertical: 12.h, horizontal: 24.w),
                      decoration: BoxDecoration(
                        color: const Color(0xA1F1CBCB),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add_circle_outline,
                              color: AppColors.red, size: 22.sp),
                          SizedBox(width: 8.w),
                          CustomText(
                            text: AppStrings.addAvailability,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.red,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Quick Actions
            Row(
              children: [
                QuickActionWidget(text: AppStrings.copyFromToday),
                SizedBox(width: 12.w),
                QuickActionWidget(text: AppStrings.standard9To5),
              ],
            ),
            SizedBox(height: 32.h),

            // Saturday Section
            DayHeaderWidget(
                day: AppStrings.saturday, date: "Oct 26", isFaded: true),

            SizedBox(height: 48.h),

            // Save Accessibility
            CustomButton(
              onTap: controller.onSaveAvailability,
              title: AppStrings.saveAvailability,
              fillColor: AppColors.red,
              textColor: AppColors.white,
              borderRadius: 100,
            ),
            SizedBox(height: 16.h),
            CustomText(
              text: AppStrings.visibleToClientsImmediatelyAfterSaving,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.gery2,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
