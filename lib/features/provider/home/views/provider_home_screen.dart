import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import 'package:barber_app/global_widgets/custom_nav_bar/provider_nav_controller.dart';
import 'package:barber_app/features/provider/bookings/view_models/provider_bookings_controller.dart';
import '../view_models/provider_home_controller.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_icons/app_icons.dart';
import 'package:barber_app/utils/app_images/app_images.dart';
import '../widgets/stat_card_widget.dart';
import '../widgets/provider_booking_card_widget.dart';

class ProviderHomeScreen extends StatelessWidget {
  const ProviderHomeScreen({super.key});

  String _getGreeting() {
    var hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning,';
    }
    if (hour < 17) {
      return 'Good Afternoon,';
    }
    if (hour < 20) {
      return 'Good Evening,';
    }
    return 'Good Night,';
  }

  @override
  Widget build(BuildContext context) {
    String greeting = _getGreeting();
    final controller = Get.put(ProviderHomeController());

    return Scaffold(
      backgroundColor: AppColors.background,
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
                            text: "$greeting ${AppStrings.providerUserName} ",
                            fontSize: 24,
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
                      borderRadius: BorderRadius.circular(9999.r),
                      border: Border.all(color: AppColors.gery2.withAlpha(40)),
                    ),
                    child: SvgPicture.asset(
                      AppIcons.notification,
                      width: 25.w,
                      height: 25.w,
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
                    child: GestureDetector(
                      onTap: () {
                        // Go to Bookings Tab (index 1)
                        if (Get.isRegistered<ProviderNavController>()) {
                          Get.find<ProviderNavController>().changeIndex(1);
                        }
                        // Set Provider Bookings Tab to Upcoming Bookings (index 2)
                        if (Get.isRegistered<ProviderBookingsController>()) {
                          Get.find<ProviderBookingsController>()
                              .onTabChanged(2);
                        } else {
                          Get.put(ProviderBookingsController()).onTabChanged(2);
                        }
                      },
                      child: Obx(() => StatCardWidget(
                        icon: Icons.calendar_today_outlined,
                        iconColor: const Color(0xFF4A90D9),
                        iconBgColor: const Color(0xFFEBF3FC),
                        label: AppStrings.myBookings,
                        value: controller.bookingList.length.toString(),
                        isNumber: true,
                      )),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Get.toNamed(AppRoutes.membershipScreen),
                      child: Obx(() => StatCardWidget(
                        icon: Icons.workspace_premium_outlined,
                        iconColor: const Color(0xFF16A34A),
                        iconBgColor: const Color(0xFFE8F5EE),
                        label: AppStrings.membershipLabel,
                        value: controller.membershipStatus.value,
                        isNumber: false,
                      )),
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
                      child: Obx(() => StatCardWidget(
                        icon: Icons.access_time,
                        iconColor: const Color(0xFFEA580C),
                        iconBgColor: const Color(0xFFFFF0EB),
                        label: AppStrings.pendingRequests,
                        value: controller.pendingRequestsCount.toString(),
                        isNumber: true,
                      )),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Obx(() => StatCardWidget(
                      icon: Icons.star_border,
                      iconColor: const Color(0xFFEAB308),
                      iconBgColor: const Color(0xFFFFF8E8),
                      label: AppStrings.rating,
                      value: controller.avgRating.toString(),
                      isNumber: true,
                      suffix: " (${controller.totalReviews})",
                    )),
                  ),
                ],
              ),
              SizedBox(height: 32.h),

              // Upcoming Bookings Header renamed to "Bookings"
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    text: "Bookings",
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black_03,
                  ),
                  GestureDetector(
                    onTap: () {
                      if (Get.isRegistered<ProviderNavController>()) {
                        Get.find<ProviderNavController>().changeIndex(1);
                      }
                    },
                    child: CustomText(
                      text: AppStrings.viewAll,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.red,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),

              // Booking Cards
              Obx(() {
                if (controller.isLoading.value) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 24.h),
                    child: const Center(
                      child: CircularProgressIndicator(color: AppColors.red),
                    ),
                  );
                }
                if (controller.bookingList.isEmpty) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 24.h),
                    child: const Center(
                      child: CustomText(
                        text: "No bookings found",
                        color: AppColors.gery2,
                      ),
                    ),
                  );
                }
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.bookingList.length > 5 ? 5 : controller.bookingList.length,
                  itemBuilder: (context, index) {
                    final booking = controller.bookingList[index];

                    // Determine status color and bg
                    Color statusColor = const Color(0xFFC2410C); // orange/pending
                    Color statusBg = const Color(0xFFFFEDD5);
                    if (booking.status?.toLowerCase() == "confirmed" || 
                        booking.status?.toLowerCase() == "approved" || 
                        booking.status?.toLowerCase() == "successful") {
                      statusColor = const Color(0xFF15803D); // confirmedGreen
                      statusBg = const Color(0xFFDCFCE7);
                    } else if (booking.status?.toLowerCase() == "cancelled") {
                      statusColor = const Color(0xFFB91C1C); // red
                      statusBg = const Color(0xFFFEE2E2);
                    }

                    // Let's resolve the user/customer image, name, service and time slot
                    String customerName = booking.fullName ?? "Guest";
                    String serviceName = booking.serviceId?.serviceName ?? "Service";
                    String dateStr = booking.bookingDate ?? "";
                    String timeRange = "${booking.from} - ${booking.to}";
                    
                    // resolve image
                    String userImage = "";
                    if (booking.serviceId?.serviceImages != null && 
                        booking.serviceId!.serviceImages!.isNotEmpty) {
                      userImage = controller.buildImageUrl(booking.serviceId!.serviceImages![0]);
                    } else {
                      userImage = AppImages.imgPng; // Default
                    }

                    return Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: ProviderBookingCardWidget(
                        imagePath: userImage,
                        name: customerName,
                        service: serviceName,
                        date: dateStr,
                        time: timeRange,
                        status: (booking.status ?? "pending").toUpperCase(),
                        statusColor: statusColor,
                        statusBgColor: statusBg,
                      ),
                    );
                  },
                );
              }),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}
