import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_images/app_images.dart';
import '../view_models/booking_status_controller.dart';

class BookingStatusScreen extends StatelessWidget {
  const BookingStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BookingStatusController());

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
          text: AppStrings.bookingStatus,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.black_03,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 16.h),

            // Status Timeline
            _buildStatusTimeline(),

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
                            color: AppColors.red,
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: CustomText(
                            text: AppStrings.pendingApproval,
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
            SizedBox(height: 40.h),

            // Cancel Button
            CustomButton(
              title: AppStrings.cancelRequest,
              fillColor: AppColors.red,
              textColor: AppColors.white,
              borderRadius: 24.r,
              onTap: controller.cancelRequest,
            ),
            SizedBox(height: 24.h),

          ],
        ),
      ),
    );
  }

  Widget _buildStatusTimeline() {
    return Column(
      children: [
        // Requested Node
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  padding: EdgeInsets.all(4.r),
                  decoration: const BoxDecoration(
                    color: AppColors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check, color: AppColors.white, size: 16.sp),
                ),
                Container(
                  width: 2.w,
                  height: 30.h,
                  color: AppColors.red,
                ),
              ],
            ),
            SizedBox(width: 16.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: AppStrings.requested,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.red,
                ),
                SizedBox(height: 4.h),
                CustomText(
                  text: AppStrings.sentOn,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.greyShade,
                ),
              ],
            ),
          ],
        ),

        // Confirmed Node
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                border:
                    Border.all(color: AppColors.gery2.withAlpha(100), width: 2),
              ),
            ),
            SizedBox(width: 16.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: AppStrings.confirmed,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.gery2,
                ),
                SizedBox(height: 4.h),
                CustomText(
                  text: AppStrings.waitingForProvider,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.gery2.withAlpha(150),
                ),
              ],
            ),
          ],
        ),
      ],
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
