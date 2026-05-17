import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import '../view_models/provider_bookings_controller.dart';
import '../models/provider_pending_request_model.dart';

class RequestsTabView extends GetView<ProviderBookingsController> {
  const RequestsTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoadingRequests.value) {
        return const Center(
          child: CircularProgressIndicator(color: AppColors.red),
        );
      }

      if (controller.pendingRequestsList.isEmpty) {
        return const Center(
          child: CustomText(
            text: "No pending requests found",
            color: AppColors.gery2,
            fontSize: 16,
          ),
        );
      }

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
                  text: "New Requests (${controller.pendingRequestsList.length})",
                  fontSize: 20,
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
                    text: "${controller.pendingRequestsList.length} Pending",
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.red,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),

            // Dynamic Request Cards
            Column(
              children: controller.pendingRequestsList.map((req) {
                final initials = req.fullName != null && req.fullName!.isNotEmpty
                    ? req.fullName![0].toUpperCase()
                    : "U";

                return Padding(
                  padding: EdgeInsets.only(bottom: 16.h),
                  child: _buildRequestCard(
                    context,
                    id: req.id ?? "",
                    name: req.fullName ?? "Guest User",
                    service: req.serviceId?.serviceName ?? "General Styling",
                    timeAgo: "Recent",
                    date: req.bookingDate ?? "Not set",
                    time: "${req.from ?? ''} — ${req.to ?? ''}",
                    location: req.businessId?.location,
                    avatarChild: Center(
                      child: CustomText(
                        text: initials,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.greyShade,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      );
    });
  }

  Widget _buildRequestCard(
    BuildContext context, {
    required String id,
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
                  width: 56.w,
                  height: 56.w,
                  color: AppColors.gery2.withAlpha(40),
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
              Icon(Icons.calendar_month, size: 20.sp, color: AppColors.greyShade),
              SizedBox(width: 8.w),
              CustomText(
                text: date,
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.greyShade,
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Icon(Icons.access_time, size: 20.sp, color: AppColors.greyShade),
              SizedBox(width: 8.w),
              CustomText(
                text: time,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.black_03,
              ),
            ],
          ),
          if (location != null && location.isNotEmpty) ...[
            SizedBox(height: 8.h),
            Row(
              children: [
                Icon(Icons.location_on_outlined, size: 22.sp, color: AppColors.greyShade),
                SizedBox(width: 8.w),
                Expanded(
                  child: CustomText(
                    text: location,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.greyShade,
                    textAlign: TextAlign.start,
                  ),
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
                  onTap: () => controller.onAcceptRequest(id),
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
                  onTap: () => controller.onDeclineRequest(id),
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
