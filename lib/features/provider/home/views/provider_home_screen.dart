import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import 'package:barber_app/global_widgets/custom_nav_bar/provider_nav_controller.dart';
import 'package:barber_app/features/provider/bookings/view_models/provider_bookings_controller.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_icons/app_icons.dart';
import 'package:barber_app/utils/app_images/app_images.dart';

class ProviderHomeScreen extends StatelessWidget {
  const ProviderHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CustomText(
                            text:
                                "${AppStrings.goodMorning} ${AppStrings.providerUserName} ",
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.black_03,
                          ),
                          Text("👋", style: TextStyle(fontSize: 22.sp)),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      CustomText(
                        text: AppStrings.readyForYourBusyDay,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.greyShade,
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.all(10.r),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: AppColors.gery2.withAlpha(40)),
                    ),
                    child: SvgPicture.asset(
                      AppIcons.notification,
                      width: 22.w,
                      height: 22.w,
                      colorFilter: const ColorFilter.mode(
                          AppColors.black_03, BlendMode.srcIn),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),

              // Stats Grid
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      icon: Icons.calendar_today_outlined,
                      iconColor: const Color(0xFF4A90D9),
                      iconBgColor: const Color(0xFFEBF3FC),
                      label: AppStrings.myBookings,
                      value: "8",
                      isNumber: true,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Get.toNamed(AppRoutes.membershipScreen),
                      child: _buildStatCard(
                        icon: Icons.workspace_premium_outlined,
                        iconColor: const Color(0xFF2E7D5A),
                        iconBgColor: const Color(0xFFE8F5EE),
                        label: AppStrings.membershipLabel,
                        value: AppStrings.bronze,
                        isNumber: false,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        // Go to Bookings Tab (index 1)
                        if (Get.isRegistered<ProviderNavController>()) {
                          Get.find<ProviderNavController>().changeIndex(1);
                        }
                        // Set Provider Bookings Tab to Requests (index 0)
                        if (Get.isRegistered<ProviderBookingsController>()) {
                          Get.find<ProviderBookingsController>()
                              .onTabChanged(0);
                        } else {
                          Get.put(ProviderBookingsController()).onTabChanged(0);
                        }
                      },
                      child: _buildStatCard(
                        icon: Icons.access_time,
                        iconColor: const Color(0xFFE8734A),
                        iconBgColor: const Color(0xFFFFF0EB),
                        label: AppStrings.pendingRequests,
                        value: "3",
                        isNumber: true,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _buildStatCard(
                      icon: Icons.star_border,
                      iconColor: const Color(0xFFD4A843),
                      iconBgColor: const Color(0xFFFFF8E8),
                      label: AppStrings.rating,
                      value: "4.9",
                      isNumber: true,
                      suffix: " (120)",
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32.h),

              // Upcoming Bookings
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    text: AppStrings.upcomingBookings,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black_03,
                  ),
                  CustomText(
                    text: AppStrings.viewAll,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.red,
                  ),
                ],
              ),
              SizedBox(height: 16.h),

              // Booking Cards
              _buildBookingCard(
                imagePath: AppImages.onboarding1,
                name: AppStrings.sarahJenkins,
                service: AppStrings.classicLashSet,
                date: "Today",
                time: "10:00 AM - 11:30 AM",
                status: AppStrings.confirmedGreen,
                statusColor: const Color(0xFF2E7D5A),
                statusBgColor: const Color(0xFFE8F5EE),
              ),
              SizedBox(height: 12.h),
              _buildBookingCard(
                imagePath: AppImages.onboarding2,
                name: AppStrings.michaelRivera,
                service: AppStrings.fullBeardGrooming,
                date: "Today",
                time: "1:30 PM - 2:15 PM",
                status: AppStrings.pending,
                statusColor: const Color(0xFFE8734A),
                statusBgColor: const Color(0xFFFFF0EB),
              ),
              SizedBox(height: 12.h),
              _buildBookingCard(
                imagePath: AppImages.onboarding3,
                name: AppStrings.emilyDavis,
                service: AppStrings.hybridLashFill,
                date: "Tomorrow",
                time: "09:00 AM - 10:30 AM",
                status: AppStrings.confirmedGreen,
                statusColor: const Color(0xFF2E7D5A),
                statusBgColor: const Color(0xFFE8F5EE),
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String label,
    required String value,
    required bool isNumber,
    String? suffix,
  }) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withAlpha(8),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, color: iconColor, size: 18.sp),
          ),
          SizedBox(height: 12.h),
          CustomText(
            text: label,
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.greyShade,
          ),
          SizedBox(height: 4.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              CustomText(
                text: value,
                fontSize: isNumber ? 28 : 20,
                fontWeight: FontWeight.bold,
                color: AppColors.black_03,
              ),
              if (suffix != null)
                CustomText(
                  text: suffix,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.greyShade,
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBookingCard({
    required String imagePath,
    required String name,
    required String service,
    required String date,
    required String time,
    required String status,
    required Color statusColor,
    required Color statusBgColor,
  }) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withAlpha(8),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24.r,
            backgroundImage: AssetImage(imagePath),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      text: name,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black_03,
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: statusBgColor,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: CustomText(
                        text: status,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: statusColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                CustomText(
                  text: service,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.red,
                ),
                SizedBox(height: 6.h),
                Row(
                  children: [
                    Icon(Icons.calendar_today_outlined,
                        size: 12.sp, color: AppColors.gery2),
                    SizedBox(width: 4.w),
                    CustomText(
                      text: date,
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: AppColors.gery2,
                    ),
                    SizedBox(width: 12.w),
                    Icon(Icons.access_time,
                        size: 12.sp, color: AppColors.gery2),
                    SizedBox(width: 4.w),
                    CustomText(
                      text: time,
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: AppColors.gery2,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
