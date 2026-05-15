import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';

class SalonServiceItem extends StatelessWidget {
  final String name;
  final String time;
  final String price;
  final bool isSelected;
  final VoidCallback onTap;

  const SalonServiceItem({
    super.key,
    required this.name,
    required this.time,
    required this.price,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: const Color(0xffF8F5F5),
          borderRadius: BorderRadius.circular(24.r),
          // Selected state border
          border: Border.all(
            color: isSelected ? AppColors.red : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black_03,
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Icon(Icons.access_time, color: AppColors.gery2, size: 14.sp),
                    SizedBox(width: 4.w),
                    CustomText(
                      text: time,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.gery2,
                    ),
                  ],
                ),
              ],
            ),
            CustomText(
              text: price,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.red,
            ),
          ],
        ),
      ),
    );
  }
}
