import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import '../../view_models/provider_bookings_controller.dart';

class RequestsTabView extends GetView<ProviderBookingsController> {
  const RequestsTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                text: "New Requests (3)",
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.black_03,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppColors.red.withAlpha(20),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: CustomText(
                  text: "3 Pending",
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.red,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),

          // Request Cards
          _buildRequestCard(
            context,
            name: "Sarah Jenkins",
            service: "Deep House Cleaning",
            timeAgo: "2 mins ago",
            date: "Thursday, 14 Oct 2023",
            time: "10:00 AM — 1:00 PM",
            location: "West Side, Downtown",
            avatarChild:
                Image.asset("assets/images/onboarding1.png", fit: BoxFit.cover),
          ),
          SizedBox(height: 16.h),

          _buildRequestCard(
            context,
            name: "Marcus Thorne",
            service: "HVAC Maintenance",
            timeAgo: "1 hour ago",
            date: "Friday, 15 Oct 2023",
            time: "02:30 PM — 04:00 PM",
            avatarChild:
                Image.asset("assets/images/onboarding2.png", fit: BoxFit.cover),
          ),
          SizedBox(height: 16.h),

          _buildRequestCard(
            context,
            name: "Bethany Lowe",
            service: "Garden Landscaping",
            timeAgo: "3 hours ago",
            date: "Saturday, 16 Oct 2023",
            time: "09:00 AM — 12:00 PM",
            avatarChild: Center(
              child: CustomText(
                text: "BL",
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.greyShade,
              ),
            ),
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }

  Widget _buildRequestCard(
    BuildContext context, {
    required String name,
    required String service,
    required String timeAgo,
    required String date,
    required String time,
    String? location,
    required Widget avatarChild,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppColors.gery2.withAlpha(50)),
      ),
      padding: EdgeInsets.all(20.r),
      child: Column(
        children: [
          // Header info
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipOval(
                child: Container(
                  width: 50.w,
                  height: 50.w,
                  color: AppColors.gery2,
                  child: avatarChild,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: name,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                    ),
                    SizedBox(height: 4.h),
                    CustomText(
                      text: service,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.red,
                    ),
                  ],
                ),
              ),
              CustomText(
                text: timeAgo,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColors.greyShade,
              ),
            ],
          ),
          SizedBox(height: 16.h),

          // Date & Time rows
          Row(
            children: [
              Icon(Icons.calendar_today_outlined,
                  size: 16.sp, color: AppColors.greyShade),
              SizedBox(width: 8.w),
              CustomText(
                text: date,
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.greyShade,
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Icon(Icons.access_time, size: 16.sp, color: AppColors.greyShade),
              SizedBox(width: 8.w),
              CustomText(
                text: time,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.black_03,
              ),
            ],
          ),
          if (location != null) ...[
            SizedBox(height: 8.h),
            Row(
              children: [
                Icon(Icons.location_on_outlined,
                    size: 16.sp, color: AppColors.greyShade),
                SizedBox(width: 8.w),
                CustomText(
                  text: location,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.greyShade,
                ),
              ],
            ),
          ],
          SizedBox(height: 20.h),

          // Accept/Decline Buttons
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => controller.onAcceptRequest("id"),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    decoration: BoxDecoration(
                      color: AppColors.red,
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                    child: Center(
                      child: CustomText(
                        text: AppStrings.accept,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: GestureDetector(
                  onTap: () => controller.onDeclineRequest("id"),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.black_03),
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                    child: Center(
                      child: CustomText(
                        text: AppStrings.decline,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black_03,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
