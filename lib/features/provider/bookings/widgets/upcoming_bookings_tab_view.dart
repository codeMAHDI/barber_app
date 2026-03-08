import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import '../view_models/provider_bookings_controller.dart';
import 'package:barber_app/global_widgets/custom_tab_selected/custom_tab_bar.dart';

class UpcomingTabView extends GetView<ProviderBookingsController> {
  const UpcomingTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Horizontal Scrollable Tabs
        Obx(() => CustomTabBar(
              tabs: [
                AppStrings.today,
                AppStrings.thisWeek,
                AppStrings.allBookings,
              ],
              selectedIndex: controller.subTabIndex.value,
              onTabSelected: controller.onSubTabChanged,
              selectedColor: AppColors.red,
              unselectedColor: AppColors.red.withAlpha(50),
              textColor: AppColors.red.withAlpha(120), // faded red
              activeTextColor: AppColors.red, // bright red
              isTextColorActive: true,
              isPadding: true,
              textSize: 12,
            )),
        SizedBox(height: 16.h),

        // Total Bookings info
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CustomText(
                    text: AppStrings.totalBookingsToday,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black_03,
                  ),
                  CustomText(
                    text: "3",
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.red,
                  ),
                ],
              ),
              SizedBox(height: 4.h),
              CustomText(
                text: "Wednesday, Oct 25, 2023",
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.red.withAlpha(150),
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h),

        // Lists
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                _buildUpcomingCard(
                  status: AppStrings.confirmed,
                  serviceName: "Deep House Cleaning",
                  personName: "Jane Cooper",
                  time: "10:00 - 12:00",
                  iconData: Icons.cleaning_services,
                  id: "1",
                ),
                SizedBox(height: 16.h),
                _buildUpcomingCard(
                  status: AppStrings.confirmed,
                  serviceName: "Plumbing Repair",
                  personName: "Robert Fox",
                  time: "14:30 - 15:30",
                  iconData: Icons.plumbing,
                  id: "2",
                ),
                SizedBox(height: 16.h),
                _buildUpcomingCard(
                  status: AppStrings.confirmed,
                  serviceName: "AC Maintenance",
                  personName: "Guy Hawkins",
                  time: "17:00 - 18:00",
                  iconData: Icons.ac_unit,
                  id: "3",
                ),
                SizedBox(height: 16.h),

                // Map/Route Image Box
                Container(
                  width: double.infinity,
                  height: 250.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24.r),
                    image: const DecorationImage(
                      image: AssetImage(
                          'assets/images/onboarding3.png'), // Placeholder image
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24.r),
                          color: AppColors.black.withAlpha(50),
                        ),
                      ),
                      Positioned(
                        bottom: 16.h,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: GestureDetector(
                            onTap: () {
                              Get.snackbar("Optimize", "Optimizing Route...");
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 24.w, vertical: 12.h),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(24.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.black.withAlpha(10),
                                    blurRadius: 10,
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.map_outlined,
                                      color: AppColors.red, size: 20.sp),
                                  SizedBox(width: 8.w),
                                  CustomText(
                                    text: AppStrings.optimizeRouteToday,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.black_03,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 32.h),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUpcomingCard({
    required String status,
    required String serviceName,
    required String personName,
    required String time,
    required IconData iconData,
    required String id,
  }) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppColors.gery2.withAlpha(50)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCFCE7), // Light green background
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 6.w,
                          height: 6.w,
                          decoration: const BoxDecoration(
                            color: Color(0xFF22C55E), // Green dot
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        CustomText(
                          text: status,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF15803D),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 12.h),
                  CustomText(
                    text: serviceName,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black_03,
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: AppColors.red.withAlpha(15),
                  shape: BoxShape.circle,
                ),
                child: Icon(iconData, color: AppColors.red, size: 24.sp),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: AppColors.red.withAlpha(15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.person_outline,
                        color: AppColors.red, size: 22.sp),
                  ),
                  SizedBox(width: 8.w),
                  CustomText(
                    text: personName,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black_03,
                  ),
                ],
              ),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: AppColors.red.withAlpha(15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.access_time,
                        color: AppColors.red, size: 22.sp),
                  ),
                  SizedBox(width: 8.w),
                  CustomText(
                    text: time,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black_03,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 24.h),
          GestureDetector(
            onTap: () => controller.onViewAppointmentDetails(id),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 14.h),
              decoration: BoxDecoration(
                color: AppColors.red.withAlpha(15),
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Center(
                child: CustomText(
                  text: AppStrings.viewAppointmentDetails,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.red,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
