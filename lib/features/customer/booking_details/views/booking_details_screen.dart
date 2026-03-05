import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_images/app_images.dart';
import '../view_models/booking_details_controller.dart';

class BookingDetailsScreen extends StatelessWidget {
  const BookingDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BookingDetailsController());

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F9FB),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Get.back(),
        ),
        title: CustomText(
          text: AppStrings.bookingDetails,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.black_03,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),

            // Confirmed Badge
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8.w,
                    height: 8.w,
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  CustomText(
                    text: AppStrings.confirmedGreen,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade700,
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Description Text
            CustomText(
              text: AppStrings.bookingConfirmedDesc,
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.greyShade,
              maxLines: 4,
            ),
            SizedBox(height: 24.h),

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
                          AppImages.elegantHairSalon, // Sample available image
                          height: 160.h,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 16.h,
                        right: 16.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1CB78D), // Green
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: CustomText(
                            text: AppStrings.completed,
                            fontSize: 10,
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
                              radius: 24.r,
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
                                Row(
                                  children: [
                                    Icon(Icons.star_border,
                                        color: Colors.orange, size: 14.sp),
                                    SizedBox(width: 4.w),
                                    CustomText(
                                      text: AppStrings.dummyProviderRating,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.gery2,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 24.h),

                        // Details Icons
                        _buildDetailRow(Icons.calendar_month_outlined,
                            AppStrings.thursdayOct24),
                        SizedBox(height: 12.h),
                        _buildDetailRow(
                            Icons.access_time, AppStrings.timeRange3To345),
                        SizedBox(height: 12.h),
                        _buildDetailRow(Icons.location_on_outlined,
                            AppStrings.dummyAddress2),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),

            // Location Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: AppStrings.locationTitle,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black_03,
                ),
                Row(
                  children: [
                    Icon(Icons.directions, color: AppColors.red, size: 16.sp),
                    SizedBox(width: 6.w),
                    CustomText(
                      text: AppStrings.getDirections,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.red,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16.h),

            // Map and Address Card
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: Image.asset(
                    AppImages.mapimage,
                    height: 180.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: 12.h,
                  left: 12.w,
                  right: 12.w,
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(24.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.black.withAlpha(20),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: AppStrings.dummyMapSalonName,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black_03,
                        ),
                        SizedBox(height: 4.h),
                        CustomText(
                          text: AppStrings.dummyMapAddress,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.greyShade,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 40.h),

            // Replace typical CustomButton with one containing a prefix icon
            GestureDetector(
              onTap: controller.rescheduleBooking,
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
                    Icon(Icons.edit_calendar,
                        color: AppColors.white, size: 20.sp),
                    SizedBox(width: 8.w),
                    CustomText(
                      text: AppStrings.rescheduleBooking,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppColors.red, size: 20.sp),
        SizedBox(width: 12.w),
        Expanded(
          child: CustomText(
            text: text,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.gery2,
          ),
        ),
      ],
    );
  }
}
