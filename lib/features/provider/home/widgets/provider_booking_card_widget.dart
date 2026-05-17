import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';

class ProviderBookingCardWidget extends StatelessWidget {
  final String imagePath;
  final String name;
  final String service;
  final String date;
  final String time;
  final String status;
  final Color statusColor;
  final Color statusBgColor;

  const ProviderBookingCardWidget({
    super.key,
    required this.imagePath,
    required this.name,
    required this.service,
    required this.date,
    required this.time,
    required this.status,
    required this.statusColor,
    required this.statusBgColor,
  });

  @override
  Widget build(BuildContext context) {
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
            radius: 40.r,
            backgroundImage: (imagePath.startsWith('http') || imagePath.startsWith('/') || imagePath.startsWith('uploads'))
                ? NetworkImage(imagePath.startsWith('http') ? imagePath : imagePath) as ImageProvider
                : AssetImage(imagePath) as ImageProvider,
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
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: statusColor,
                      ),

                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                CustomText(
                  text: service,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.red,
                ),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Icon(Icons.calendar_month,
                        size: 20.sp, color: AppColors.gery2),
                    SizedBox(width: 4.w),
                    CustomText(
                      text: date,
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: AppColors.gery2,
                    ),
                    SizedBox(width: 12.w),
                    Icon(Icons.access_time,
                        size: 20.sp, color: AppColors.gery2),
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
