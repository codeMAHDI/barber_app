import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import '../view_models/my_bookings_controller.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(MyBookingsController()); // Keep controller if logic is needed

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF9F9FB),
        appBar: AppBar(
          backgroundColor: AppColors.white,
          elevation: 0,
          leading: IconButton(
            icon: Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: AppColors.red.withAlpha(20),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.arrow_back, color: AppColors.red, size: 20.sp),
            ),
            onPressed: () {
              // Just in case it's reached via push, though it's typically a main tab
              if (Get.previousRoute.isNotEmpty) Get.back();
            },
          ),
          centerTitle: true,
          title: CustomText(
            text: AppStrings.myBookings,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.black_03,
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 16.w),
              child: Container(
                padding: EdgeInsets.all(6.r),
                decoration: BoxDecoration(
                  color: AppColors.gery2.withAlpha(30),
                  shape: BoxShape.circle,
                ),
                child:
                    Icon(Icons.more_horiz, color: AppColors.gery2, size: 20.sp),
              ),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(60.h),
            child: Container(
              alignment: Alignment.centerLeft,
              child: TabBar(
                isScrollable: true,
                padding: EdgeInsets.only(left: 8.w, bottom: 8.h),
                labelColor: AppColors.black_03,
                unselectedLabelColor: AppColors.gery2.withAlpha(150),
                labelStyle:
                    TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                unselectedLabelStyle:
                    TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
                indicatorColor: AppColors.red,
                indicatorWeight: 3,
                indicatorPadding: EdgeInsets.symmetric(horizontal: 16.w),
                indicatorSize: TabBarIndicatorSize.label,
                dividerColor: AppColors.gery2.withAlpha(30),
                tabs: [
                  Tab(text: AppStrings.upcoming),
                  Tab(text: AppStrings.history),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            // Upcoming Tab
            _buildUpcomingList(),

            // History Tab (similar UI)
            _buildHistoryList(),
          ],
        ),
      ),
    );
  }

  Widget _buildUpcomingList() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: AppStrings.currentBookings,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.gery2,
          ),
          SizedBox(height: 16.h),
          _buildBookingCard(
            title: AppStrings.sereneSpa,
            subtitle: AppStrings.deepTissueMassage,
            dateTime: "Oct 24, 2023 • 14:00",
            iconColor: const Color(0xFF1B2A3B), // Dark blue from image
            iconLetter: "S",
            isUpcoming: true,
          ),
          SizedBox(height: 16.h),
          _buildBookingCard(
            title: AppStrings.elitePerformance,
            subtitle: AppStrings.personalTraining,
            dateTime: "Oct 28, 2023 • 09:30",
            iconColor: const Color(0xFFF6A444), // Orange from image
            iconLetter: "E",
            isUpcoming: true,
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryList() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: AppStrings.history.toUpperCase(),
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.gery2,
          ),
          SizedBox(height: 16.h),
          _buildBookingCard(
            title: AppStrings.radiantYoga,
            subtitle: AppStrings.advancedVinyasa,
            dateTime: "Oct 12, 2023 • 18:00",
            iconColor: const Color(0xFFE6B89C), // Peach from image
            iconLetter: "R",
            isUpcoming: false,
          ),
        ],
      ),
    );
  }

  Widget _buildBookingCard({
    required String title,
    required String subtitle,
    required String dateTime,
    required Color iconColor,
    required String iconLetter,
    required bool isUpcoming,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppColors.gery2.withAlpha(20)),
        boxShadow: [
          BoxShadow(
            color: AppColors.greyShade.withAlpha(10),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.r),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon Avatar
                Container(
                  width: 50.w,
                  height: 50.w,
                  decoration: BoxDecoration(
                    color: iconColor,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: CustomText(
                      text: iconLetter,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                ),
                SizedBox(width: 16.w),

                // Titles
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: title,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black_03,
                        maxLines: 2,
                      ),
                      SizedBox(height: 4.h),
                      CustomText(
                        text: subtitle,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.greyShade,
                      ),
                    ],
                  ),
                ),

                // Badge
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: isUpcoming
                        ? AppColors.red.withAlpha(20)
                        : AppColors.gery2.withAlpha(30),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: CustomText(
                    text: isUpcoming
                        ? AppStrings.upcoming.toUpperCase()
                        : AppStrings.completed,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: isUpcoming ? AppColors.red : AppColors.gery2,
                  ),
                ),
              ],
            ),
          ),

          Divider(color: AppColors.gery2.withAlpha(30), height: 1),

          // Bottom area Date & Action
          Padding(
            padding: EdgeInsets.all(16.r),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                        isUpcoming
                            ? Icons.calendar_today
                            : Icons.calendar_month_outlined,
                        color: AppColors.red,
                        size: 14.sp),
                    SizedBox(width: 6.w),
                    CustomText(
                      text: dateTime,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black_03.withAlpha(200),
                    ),
                  ],
                ),
                isUpcoming
                    ? GestureDetector(
                        onTap: () =>
                            Get.toNamed(AppRoutes.bookingDetailsScreen),
                        child: Row(
                          children: [
                            CustomText(
                              text: AppStrings.viewDetails,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.red,
                            ),
                          ],
                        ),
                      )
                    : Row(
                        children: [
                          CustomText(
                            text: "Rebook",
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.gery2,
                          ),
                          SizedBox(width: 4.w),
                          Icon(Icons.refresh,
                              color: AppColors.gery2, size: 14.sp),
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
