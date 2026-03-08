import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';

class BookingCardWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final String dateTime;
  final Color iconColor;
  final String iconLetter;
  final bool isUpcoming;

  const BookingCardWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.dateTime,
    required this.iconColor,
    required this.iconLetter,
    required this.isUpcoming,
  });

  @override
  Widget build(BuildContext context) {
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
                  width: 60.w,
                  height: 60.w,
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
                        textAlign: TextAlign.start,
                        text: title,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black_03,
                        maxLines: 4,
                      ),
                      SizedBox(height: 10.h),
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
                      fontSize: 14,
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
                              fontSize: 13,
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
