import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';

class TimeSlotWidget extends StatelessWidget {
  final String time;
  final bool isSelected;

  const TimeSlotWidget({
    super.key,
    required this.time,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFFFF0EB) : AppColors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: isSelected
              ? AppColors.red.withAlpha(100)
              : AppColors.gery2.withAlpha(50),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.access_time,
              color: isSelected ? AppColors.red : AppColors.black_03,
              size: 20.sp),
          SizedBox(width: 8.w),
          CustomText(
            text: time,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isSelected ? AppColors.red : AppColors.black_03,
          ),
          if (isSelected) ...[
            SizedBox(width: 8.w),
            Icon(Icons.close, color: AppColors.red, size: 20.sp),
          ]
        ],
      ),
    );
  }
}
