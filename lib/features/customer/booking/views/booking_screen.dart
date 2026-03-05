import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/global_widgets/custom_text_field/custom_text_field.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import '../view_models/booking_controller.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BookingController());

    // Dummy data for available times
    final todayTimes = ["9:00 AM", "10:30 AM", "1:00 PM", "2:30 PM"];
    final tomorrowTimes = ["11:00 AM", "12:30 PM", "2:00 PM", "4:30 PM"];

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Get.back(),
        ),
        title: CustomText(
          text: AppStrings.haircut,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.black_03,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16.h),

                    // Selected Service Card
                    Container(
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        color: AppColors.red.withAlpha(10),
                        border: Border.all(color: AppColors.red.withAlpha(30)),
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(12.r),
                            decoration: const BoxDecoration(
                              color: AppColors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.content_cut,
                              color: AppColors.white,
                              size: 20.sp,
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: AppStrings.premiumHaircut,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AppColors.black_03,
                              ),
                              SizedBox(height: 4.h),
                              CustomText(
                                text: "45 Minutes • \$35.00",
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.gery2,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 32.h),

                    // Today Schedule
                    CustomText(
                      text: AppStrings.today,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                    ),
                    SizedBox(height: 16.h),
                    Wrap(
                      spacing: 12.w,
                      runSpacing: 12.h,
                      children: todayTimes
                          .map((time) => Obx(() {
                                final isSelected =
                                    controller.selectedDate.value ==
                                            AppStrings.today &&
                                        controller.selectedTime.value == time;
                                return _buildTimeChip(time, isSelected, () {
                                  controller.selectTime(AppStrings.today, time);
                                });
                              }))
                          .toList(),
                    ),
                    SizedBox(height: 32.h),

                    // Tomorrow Schedule
                    CustomText(
                      text: AppStrings.tomorrow,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                    ),
                    SizedBox(height: 16.h),
                    Wrap(
                      spacing: 12.w,
                      runSpacing: 12.h,
                      children: tomorrowTimes
                          .map((time) => Obx(() {
                                final isSelected =
                                    controller.selectedDate.value ==
                                            AppStrings.tomorrow &&
                                        controller.selectedTime.value == time;
                                return _buildTimeChip(time, isSelected, () {
                                  controller.selectTime(
                                      AppStrings.tomorrow, time);
                                });
                              }))
                          .toList(),
                    ),
                    SizedBox(height: 32.h),

                    // Forms
                    CustomText(
                      text: AppStrings.fullName,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      hintText: AppStrings.enterFullName,
                      fillColor: AppColors.gery2.withAlpha(10),
                      fieldBorderRadius: 16.r,
                      fieldBorderColor: AppColors.gery2.withAlpha(30),
                      isPrefixIcon: false,
                    ),
                    SizedBox(height: 24.h),

                    CustomText(
                      text: AppStrings.phoneNumber,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      hintText: AppStrings.enterPhoneNumber,
                      fillColor: AppColors.gery2.withAlpha(10),
                      fieldBorderRadius: 16.r,
                      fieldBorderColor: AppColors.gery2.withAlpha(30),
                      keyboardType: TextInputType.phone,
                      isPrefixIcon: false,
                    ),
                    SizedBox(height: 24.h),

                    CustomText(
                      text: AppStrings.notesOptional,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      hintText: AppStrings.enterNotes,
                      fillColor: AppColors.gery2.withAlpha(10),
                      fieldBorderRadius: 16.r,
                      fieldBorderColor: AppColors.gery2.withAlpha(30),
                      maxLines: 4,
                      isPrefixIcon: false,
                    ),
                    SizedBox(height: 48.h),
                  ],
                ),
              ),
            ),

            // Bottom Button
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: AppColors.white,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.greyShade.withAlpha(20),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: CustomButton(
                title: "${AppStrings.requestBooking}  >",
                fillColor: AppColors.red,
                textColor: AppColors.white,
                borderRadius: 24.r,
                onTap: controller.requestBooking,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeChip(String time, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.red : AppColors.red.withAlpha(20),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: CustomText(
          text: time,
          fontSize: 14,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          color: isSelected ? AppColors.white : AppColors.red,
        ),
      ),
    );
  }
}
