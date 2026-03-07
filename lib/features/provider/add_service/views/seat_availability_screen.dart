import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';

import '../view_models/add_service_controller.dart';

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
            _buildDayHeader(AppStrings.today, "Oct 24"),
            SizedBox(height: 16.h),
            Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: [
                _buildTimeSlot("09:00 AM", isSelected: true),
                _buildTimeSlot("10:30 AM"),
                _buildTimeSlot("01:00 PM"),
                _buildAddSlotButton(),
              ],
            ),
            SizedBox(height: 32.h),

            // Tomorrow Section
            _buildDayHeader(AppStrings.tomorrow, "Oct 25"),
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
                      color: const Color(0xFFFFF0EB),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.edit_calendar,
                        color: AppColors.red, size: 28.sp),
                  ),
                  SizedBox(height: 16.h),
                  CustomText(
                    text: AppStrings.noSlotsAddedYet,
                    fontSize: 16,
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
                        color: const Color(0xFFFFF0EB),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add_circle_outline,
                              color: AppColors.red, size: 18.sp),
                          SizedBox(width: 8.w),
                          CustomText(
                            text: AppStrings.addAvailability,
                            fontSize: 14,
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
                _buildQuickAction(AppStrings.copyFromToday),
                SizedBox(width: 12.w),
                _buildQuickAction(AppStrings.standard9To5),
              ],
            ),
            SizedBox(height: 32.h),

            // Saturday Section
            _buildDayHeader(AppStrings.saturday, "Oct 26", isFaded: true),

            SizedBox(height: 48.h),

            // Save Accessibility
            CustomButton(
              onTap: controller.onSaveAvailability,
              title: AppStrings.saveAvailability,
              fillColor: AppColors.red,
              textColor: AppColors.white,
            ),
            SizedBox(height: 16.h),
            CustomText(
              text: AppStrings.visibleToClientsImmediatelyAfterSaving,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: AppColors.greyShade,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }

  Widget _buildDayHeader(String day, String date, {bool isFaded = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          text: day,
          fontSize: 20,
          fontWeight: FontWeight.w900,
          color: isFaded ? AppColors.greyShade : AppColors.black_03,
        ),
        CustomText(
          text: date,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: isFaded ? AppColors.red.withAlpha(150) : AppColors.red,
        ),
      ],
    );
  }

  Widget _buildTimeSlot(String time, {bool isSelected = false}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFFFF0EB) : AppColors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: isSelected
              ? AppColors.red.withAlpha(100)
              : AppColors.gery2.withAlpha(50),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.access_time,
              color: isSelected ? AppColors.red : AppColors.black_03,
              size: 16.sp),
          SizedBox(width: 8.w),
          CustomText(
            text: time,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isSelected ? AppColors.red : AppColors.black_03,
          ),
          if (isSelected) ...[
            SizedBox(width: 8.w),
            Icon(Icons.close, color: AppColors.red, size: 16.sp),
          ]
        ],
      ),
    );
  }

  Widget _buildAddSlotButton() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.add, color: AppColors.red, size: 16.sp),
          SizedBox(width: 8.w),
          CustomText(
            text: AppStrings.addSlot,
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppColors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: CustomText(
        text: text,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.greyShade,
      ),
    );
  }
}
