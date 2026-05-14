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


class SeatAvailabilityScreen extends StatelessWidget {
  const SeatAvailabilityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AddServiceController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.seatAvailability,
        titleColor: AppColors.black_03,
        leftIcon: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Obx(() {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: "Add your available dates and time slots for this service.",
                fontSize: 14,
                color: AppColors.greyShade,
              ),
              SizedBox(height: 24.h),

              if (controller.availabilityList.isEmpty)
                Center(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(36.r),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(16.r),
                          decoration: const BoxDecoration(
                            color: Color(0xFFF3DADA),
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
                          text: "Tap the button below to start adding your availability.",
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.greyShade,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.availabilityList.length,
                  separatorBuilder: (context, index) => SizedBox(height: 32.h),
                  itemBuilder: (context, index) {
                    var item = controller.availabilityList[index];
                    return Container(
                      padding: EdgeInsets.all(20.r),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(24.r),
                        border: Border.all(color: AppColors.gery2.withOpacity(0.2)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header: Date and Delete Icon
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              DayHeaderWidget(day: item.date, date: ""),
                              GestureDetector(
                                onTap: () => controller.removeDateSlot(item.date),
                                child: Container(
                                  padding: EdgeInsets.all(8.r),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF3DADA),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(Icons.delete_outline, color: AppColors.red, size: 20.sp),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          Divider(color: AppColors.gery2.withOpacity(0.2), height: 1),
                          SizedBox(height: 16.h),

                          // Capacity Control per Date
                          Row(
                            children: [
                              Icon(Icons.people_outline, color: AppColors.greyShade, size: 20.sp),
                              SizedBox(width: 8.w),
                              CustomText(
                                text: "Available Seats",
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AppColors.black_03,
                              ),
                              const Spacer(),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF9F9F9),
                                  borderRadius: BorderRadius.circular(50.r),
                                  border: Border.all(color: AppColors.gery2.withOpacity(0.2)),
                                ),
                                child: Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () => controller.decreaseDateCapacity(item.date),
                                      child: Icon(Icons.remove_circle_outline, color: AppColors.red, size: 22.sp),
                                    ),
                                    SizedBox(width: 16.w),
                                    CustomText(
                                      text: item.availableSeats,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.black_03,
                                    ),
                                    SizedBox(width: 16.w),
                                    GestureDetector(
                                      onTap: () => controller.increaseDateCapacity(item.date),
                                      child: Icon(Icons.add_circle_outline, color: AppColors.red, size: 22.sp),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          Divider(color: AppColors.gery2.withOpacity(0.2), height: 1),
                          SizedBox(height: 16.h),

                          // Time Slots Section
                          Row(
                            children: [
                              Icon(Icons.access_time, color: AppColors.greyShade, size: 20.sp),
                              SizedBox(width: 8.w),
                              CustomText(
                                text: "Time Slots",
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AppColors.black_03,
                              ),
                            ],
                          ),
                          SizedBox(height: 12.h),

                          Wrap(
                            spacing: 12.w,
                            runSpacing: 12.h,
                            children: [
                              ...item.slots.map((slot) => GestureDetector(
                                onLongPress: () => controller.removeTimeSlot(item.date, slot),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    TimeSlotWidget(time: "${slot.from} - ${slot.to}", isSelected: true),
                                    Positioned(
                                      top: -5,
                                      right: -5,
                                      child: GestureDetector(
                                        onTap: () => controller.removeTimeSlot(item.date, slot),
                                        child: Container(
                                          decoration: const BoxDecoration(
                                            color: AppColors.red,
                                            shape: BoxShape.circle,
                                          ),
                                          padding: EdgeInsets.all(4.r),
                                          child: Icon(Icons.close, color: AppColors.white, size: 10.sp),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              )),
                              GestureDetector(
                                onTap: () async {
                                  TimeOfDay? pickedStartTime = await showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now(),
                                  helpText: "SELECT START TIME",
                                  builder: (context, child) => Theme(
                                    data: Theme.of(context).copyWith(
                                      colorScheme: const ColorScheme.light(
                                        primary: AppColors.red,
                                        onPrimary: Colors.white,
                                        onSurface: Colors.black,
                                      ),
                                    ),
                                    child: child!,
                                  ),
                                );
                                if (pickedStartTime != null) {
                                  // ignore: use_build_context_synchronously
                                  TimeOfDay? pickedEndTime = await showTimePicker(
                                    context: context,
                                    initialTime: pickedStartTime,
                                    helpText: "SELECT END TIME",
                                    builder: (context, child) => Theme(
                                      data: Theme.of(context).copyWith(
                                        colorScheme: const ColorScheme.light(
                                          primary: AppColors.red,
                                          onPrimary: Colors.white,
                                          onSurface: Colors.black,
                                        ),
                                      ),
                                      child: child!,
                                    ),
                                  );

                                  if (pickedEndTime != null) {
                                    // ignore: use_build_context_synchronously
                                    String formattedStart = pickedStartTime.format(context);
                                    // ignore: use_build_context_synchronously
                                    String formattedEnd = pickedEndTime.format(context);
                                    controller.addTimeSlot(item.date, formattedStart, formattedEnd);
                                  }
                                }
                              },
                              child: const AddSlotButtonWidget(),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                  },
                ),

              SizedBox(height: 24.h),
              
              // Add New Date Button
              GestureDetector(
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                    builder: (context, child) => Theme(
                      data: Theme.of(context).copyWith(
                        colorScheme: const ColorScheme.light(
                          primary: AppColors.red, // header background color
                          onPrimary: Colors.white, // header text color
                          onSurface: Colors.black, // body text color
                        ),
                        textButtonTheme: TextButtonThemeData(
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.red, // button text color
                          ),
                        ),
                      ),
                      child: child!,
                    ),
                  );
                  if (pickedDate != null) {
                    List<String> months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
                    String formattedDate = "${months[pickedDate.month - 1]} ${pickedDate.day}";
                    controller.addDateSlot(formattedDate);
                  }
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  decoration: BoxDecoration(
                    color: const Color(0xA1F1CBCB),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(color: AppColors.red.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.calendar_month_outlined, color: AppColors.red, size: 24.sp),
                      SizedBox(width: 8.w),
                      CustomText(
                        text: "Add New Date",
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.red,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 48.h),

              // Save Accessibility
              CustomButton(
                onTap: controller.isSubmitting.value ? () {} : controller.onSaveAvailability,
                title: controller.isSubmitting.value ? "Saving..." : AppStrings.saveAvailability,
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
          );
        }),
      ),
    );
  }
}
