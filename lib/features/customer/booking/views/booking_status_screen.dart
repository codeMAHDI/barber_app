import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_images/app_images.dart';
import '../view_models/booking_status_controller.dart';
import '../widgets/detail_row.dart';
import '../widgets/status_timeline.dart';

class BookingStatusScreen extends StatelessWidget {
  const BookingStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BookingStatusController());

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.bookingStatus,
        leftIcon: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 16.h),

            // Status Timeline
            StatusTimeline(),

            SizedBox(height: 32.h),

            // Main Card
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(24.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.greyShade.withAlpha(20),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Top Image with Banner
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(24.r)),
                        child: Image.asset(
                          AppImages.elegantHairSalon,
                          height: 250.h,
                          width: double.infinity,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      Positioned(
                        top: 16.h,
                        right: 16.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: AppColors.red,
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: CustomText(
                            text: AppStrings.pendingApproval,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Content Area
                  Padding(
                    padding: EdgeInsets.all(20.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: AppStrings.classicMensHaircut,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black_03,
                        ),
                        SizedBox(height: 4.h),
                        CustomText(
                          text: AppStrings.theGoldenScissors,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.greyShade,
                        ),
                        SizedBox(height: 16.h),
                        Divider(color: AppColors.gery2.withAlpha(30)),
                        SizedBox(height: 16.h),

                        // Provider Info
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 30.r,
                              backgroundImage: AssetImage(
                                  AppImages.imgPng), // placeholder user
                            ),
                            SizedBox(width: 12.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: AppStrings.dummyProviderName,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.black_03,
                                ),
                                SizedBox(height: 5.h),
                                Row(
                                  children: [
                                    Icon(Icons.star_border,
                                        color: Colors.red, size: 20.sp),
                                    SizedBox(width: 4.w),
                                    CustomText(
                                      text: AppStrings.dummyProviderRating,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.gery2,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 20.h),

                        // Details Icons
                        DetailRow(
                            icon: Icons.calendar_month_outlined,
                            text: AppStrings.thursdayOct24),
                        SizedBox(height: 12.h),
                        DetailRow(
                            icon: Icons.access_time,
                            text: AppStrings.timeRange3To345),
                        SizedBox(height: 12.h),
                        DetailRow(
                            icon: Icons.location_on_outlined,
                            text: AppStrings.dummyAddress2),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),

            // Cancel Button
            CustomButton(
              title: AppStrings.cancelRequest,
              fillColor: AppColors.red,
              textColor: AppColors.white,
              borderRadius: 24.r,
              onTap: controller.cancelRequest,
            ),
            SizedBox(height: 50.h),
          ],
        ),
      ),
    );
  }
}
