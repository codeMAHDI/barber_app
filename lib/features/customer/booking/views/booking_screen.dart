import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/global_widgets/custom_text_field/custom_text_field.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import '../view_models/booking_controller.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BookingController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: "Book Service",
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
                      padding: EdgeInsets.all(16.r),
                      decoration: BoxDecoration(
                        color: AppColors.red.withAlpha(12),
                        border: Border.all(color: AppColors.red.withAlpha(20)),
                        borderRadius: BorderRadius.circular(24.r),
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
                              size: 24.sp,
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: controller.service.serviceName ?? "Service",
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.black_03,
                                ),
                                SizedBox(height: 4.h),
                                CustomText(
                                  text: "${controller.service.serviceDuration} Minutes • \$${controller.service.servicePrice}",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.gery2,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 32.h),

                    // Calendar
                    CustomText(
                      text: "Select Date",
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                    ),
                    SizedBox(height: 16.h),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(16.r),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black.withAlpha(10),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Obx(() => TableCalendar(
                        firstDay: DateTime.now(),
                        lastDay: DateTime.now().add(const Duration(days: 30)),
                        focusedDay: controller.selectedDate.value ?? DateTime.now(),
                        currentDay: DateTime.now(),
                        calendarFormat: CalendarFormat.month,
                        selectedDayPredicate: (day) {
                          return isSameDay(controller.selectedDate.value, day);
                        },
                        onDaySelected: (selectedDay, focusedDay) {
                          controller.selectDate(selectedDay);
                        },
                        headerStyle: HeaderStyle(
                          formatButtonVisible: false,
                          titleCentered: true,
                          titleTextStyle: TextStyle(
                            color: AppColors.black_03,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        calendarStyle: CalendarStyle(
                          selectedDecoration: const BoxDecoration(
                            color: AppColors.red,
                            shape: BoxShape.circle,
                          ),
                          todayDecoration: BoxDecoration(
                            color: AppColors.red.withAlpha(50),
                            shape: BoxShape.circle,
                          ),
                          markerDecoration: const BoxDecoration(
                            color: AppColors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                      )),
                    ),
                    SizedBox(height: 32.h),

                    // Time Slots
                    CustomText(
                      text: "Select Time Slots",
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(text: "From", fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.black_03),
                              SizedBox(height: 8.h),
                              InkWell(
                                onTap: () => controller.selectFromTime(context),
                                child: Obx(() => Container(
                                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                                  decoration: BoxDecoration(
                                    color: AppColors.red.withAlpha(7),
                                    borderRadius: BorderRadius.circular(16.r),
                                    border: Border.all(color: AppColors.red.withAlpha(30)),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        controller.selectedFromTime.value == null 
                                          ? "Start Time" 
                                          : controller.formatTimeOfDay(controller.selectedFromTime.value),
                                        style: TextStyle(color: AppColors.black_03),
                                      ),
                                      Icon(Icons.access_time, color: AppColors.red, size: 18.sp),
                                    ],
                                  ),
                                )),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(text: "To", fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.black_03),
                              SizedBox(height: 8.h),
                              InkWell(
                                onTap: () => controller.selectToTime(context),
                                child: Obx(() => Container(
                                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                                  decoration: BoxDecoration(
                                    color: AppColors.red.withAlpha(7),
                                    borderRadius: BorderRadius.circular(16.r),
                                    border: Border.all(color: AppColors.red.withAlpha(30)),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        controller.selectedToTime.value == null 
                                          ? "End Time" 
                                          : controller.formatTimeOfDay(controller.selectedToTime.value),
                                        style: TextStyle(color: AppColors.black_03),
                                      ),
                                      Icon(Icons.access_time, color: AppColors.red, size: 18.sp),
                                    ],
                                  ),
                                )),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 32.h),

                    // Information Forms
                    CustomText(
                      text: "Personal Information",
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                    ),
                    SizedBox(height: 16.h),
                    
                    CustomText(text: AppStrings.fullName, fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.black_03),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      textEditingController: controller.fullNameController,
                      hintText: AppStrings.enterFullName,
                      hintStyle: TextStyle(color: AppColors.gery2),
                      fillColor: AppColors.red.withAlpha(7),
                      fieldBorderRadius: 16.r,
                      fieldBorderColor: AppColors.red.withAlpha(30),
                    ),
                    SizedBox(height: 20.h),

                    CustomText(text: AppStrings.phoneNumber, fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.black_03),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      textEditingController: controller.phoneNumberController,
                      hintText: AppStrings.enterPhoneNumber,
                      hintStyle: TextStyle(color: AppColors.gery2),
                      fillColor: AppColors.red.withAlpha(7),
                      fieldBorderRadius: 16.r,
                      fieldBorderColor: AppColors.red.withAlpha(30),
                      keyboardType: TextInputType.phone,
                    ),
                    SizedBox(height: 20.h),

                    // Seat Number Counter
                    CustomText(text: "Seat Number", fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.black_03),
                    SizedBox(height: 8.h),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                      decoration: BoxDecoration(
                        color: AppColors.red.withAlpha(7),
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(color: AppColors.red.withAlpha(30)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(text: "Number of Seats", fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.black_03),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: controller.decrementSeat,
                                child: Container(
                                  padding: EdgeInsets.all(8.r),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: AppColors.red.withAlpha(30)),
                                  ),
                                  child: Icon(Icons.remove, color: AppColors.red, size: 16.sp),
                                ),
                              ),
                              SizedBox(width: 16.w),
                              Obx(() => CustomText(
                                text: controller.seatCount.value.toString(),
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.black_03,
                              )),
                              SizedBox(width: 16.w),
                              GestureDetector(
                                onTap: controller.incrementSeat,
                                child: Container(
                                  padding: EdgeInsets.all(8.r),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: AppColors.red.withAlpha(30)),
                                  ),
                                  child: Icon(Icons.add, color: AppColors.red, size: 16.sp),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.h),

                    CustomText(text: AppStrings.notesOptional, fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.black_03),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      textEditingController: controller.notesController,
                      hintText: AppStrings.enterNotes,
                      hintStyle: TextStyle(color: AppColors.gery2),
                      fillColor: AppColors.red.withAlpha(7),
                      fieldBorderRadius: 16.r,
                      fieldBorderColor: AppColors.red.withAlpha(30),
                      maxLines: 4,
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
              child: Obx(() => CustomButton(
                title: controller.isLoading.value ? "Processing..." : "${AppStrings.requestBooking}  >",
                fillColor: AppColors.red,
                textColor: AppColors.white,
                borderRadius: 24.r,
                onTap: controller.isLoading.value ? () {} : () => controller.requestBooking(),
              )),
            ),
          ],
        ),
      ),
    );
  }
}
