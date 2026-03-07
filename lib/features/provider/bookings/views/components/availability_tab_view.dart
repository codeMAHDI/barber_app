import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import '../../view_models/provider_bookings_controller.dart';

class AvailabilityTabView extends GetView<ProviderBookingsController> {
  const AvailabilityTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Availability Toggle
          Container(
            padding: EdgeInsets.all(20.r),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withAlpha(5),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: AppStrings.availableToday,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                    ),
                    SizedBox(height: 4.h),
                    CustomText(
                      text: AppStrings.acceptingNewAppointments,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.greyShade,
                    ),
                  ],
                ),
                Obx(() => Switch(
                      value: controller.isAvailableToday.value,
                      onChanged: controller.toggleAvailability,
                      activeColor: AppColors.white,
                      activeTrackColor: AppColors.red,
                      inactiveThumbColor: AppColors.white,
                      inactiveTrackColor: AppColors.gery2,
                    )),
              ],
            ),
          ),
          SizedBox(height: 24.h),

          // Today's Schedule Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                text: AppStrings.todaysSchedule,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.black_03,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppColors.red.withAlpha(15),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: CustomText(
                  text: "3 ${AppStrings.slotsActive}",
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.red,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),

          // Time Slots list
          _buildTimeSlot(
            startTime: "09:00 AM",
            endTime: "11:30 AM",
            sessionName: AppStrings.morningSession,
            duration: "2.5 hours",
            id: 1,
            isOverlap: false,
          ),
          _buildTimeSlot(
            startTime: "11:00 AM",
            endTime: "01:00 PM",
            sessionName: AppStrings.lunchSession,
            duration: "2.0 hours",
            id: 2,
            isOverlap: true,
          ),
          _buildTimeSlot(
            startTime: "02:00 PM",
            endTime: "05:00 PM",
            sessionName: AppStrings.afternoonBlock,
            duration: "3.0 hours",
            id: 3,
            isOverlap: false,
          ),

          SizedBox(height: 16.h),

          // Info Box
          Container(
            padding: EdgeInsets.all(20.r),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: AppColors.gery2.withAlpha(30)),
            ),
            child: Column(
              children: [
                Icon(Icons.info_outline,
                    color: AppColors.greyShade, size: 24.sp),
                SizedBox(height: 12.h),
                CustomText(
                  text: AppStrings.customersCanOnlyBookYou,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.greyShade,
                  textAlign: TextAlign.center,
                  maxLines: 3,
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),

          // Add New Time Slot Button
          GestureDetector(
            onTap: controller.onAddNewTimeSlot,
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
                  Icon(Icons.add_circle_outline,
                      color: AppColors.white, size: 20.sp),
                  SizedBox(width: 8.w),
                  CustomText(
                    text: AppStrings.addNewTimeSlot,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }

  Widget _buildTimeSlot({
    required String startTime,
    required String endTime,
    required String sessionName,
    required String duration,
    required int id,
    bool isOverlap = false,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: isOverlap ? AppColors.red.withAlpha(10) : AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isOverlap
              ? AppColors.red.withAlpha(50)
              : AppColors.gery2.withAlpha(30),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: isOverlap ? AppColors.red : AppColors.red.withAlpha(20),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.access_time,
              color: isOverlap ? AppColors.white : AppColors.red,
              size: 20.sp,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomText(
                      text: startTime,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: Icon(Icons.arrow_forward,
                          size: 14.sp, color: AppColors.greyShade),
                    ),
                    CustomText(
                      text: endTime,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                CustomText(
                  text: "$sessionName • $duration",
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.greyShade,
                ),
                if (isOverlap) ...[
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(Icons.warning_amber_rounded,
                          color: AppColors.red, size: 14.sp),
                      SizedBox(width: 4.w),
                      CustomText(
                        text: AppStrings.overlapsWithMorningSession,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.red,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          IconButton(
            onPressed: () => controller.onDeleteTimeSlot(id),
            icon: Icon(Icons.delete_outline,
                color: isOverlap ? AppColors.red : AppColors.greyShade),
          ),
        ],
      ),
    );
  }
}
