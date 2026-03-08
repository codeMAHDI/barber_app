import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/global_widgets/custom_text_field/custom_text_field.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import '../view_models/booking_controller.dart';
import '../widgets/time_chip.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BookingController());

    // Dummy data for available times
    final todayTimes = ["9:00 AM", "10:30 AM", "1:00 PM", "2:30 PM"];
    final tomorrowTimes = ["11:00 AM", "12:30 PM", "2:00 PM", "4:30 PM"];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.haircut,
        leftIcon: true,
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
                        color: AppColors.red.withAlpha(12),
                        border: Border.all(color: AppColors.red.withAlpha(5)),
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
                              size: 25.sp,
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: AppStrings.premiumHaircut,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.black_03,
                              ),
                              SizedBox(height: 4.h),
                              CustomText(
                                text: "45 Minutes • \$35.00",
                                fontSize: 14,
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
                      fontSize: 18,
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
                                return TimeChip(
                                  time: time,
                                  isSelected: isSelected,
                                  onTap: () {
                                    controller.selectTime(
                                        AppStrings.today, time);
                                  },
                                );
                              }))
                          .toList(),
                    ),
                    SizedBox(height: 24.h),

                    // Tomorrow Schedule
                    CustomText(
                      text: AppStrings.tomorrow,
                      fontSize: 18,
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
                                return TimeChip(
                                  time: time,
                                  isSelected: isSelected,
                                  onTap: () {
                                    controller.selectTime(
                                        AppStrings.tomorrow, time);
                                  },
                                );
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
                      hintStyle: TextStyle(color: AppColors.gery2),
                      fillColor: AppColors.red.withAlpha(7),
                      fieldBorderRadius: 16.r,
                      fieldBorderColor: AppColors.red.withAlpha(45),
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
                      hintStyle: TextStyle(color: AppColors.gery2),
                      hintText: AppStrings.enterPhoneNumber,
                      fillColor: AppColors.red.withAlpha(7),
                      fieldBorderRadius: 16.r,
                      fieldBorderColor: AppColors.red.withAlpha(45),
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
                      hintStyle: TextStyle(color: AppColors.gery2),
                      hintText: AppStrings.enterNotes,
                      fillColor: AppColors.red.withAlpha(7),
                      fieldBorderRadius: 16.r,
                      fieldBorderColor: AppColors.red.withAlpha(45),
                      maxLines: 5,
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
}
