import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';

class StatCardWidget extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;
  final String label;
  final String value;
  final bool isNumber;
  final String? suffix;

  const StatCardWidget({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
    required this.label,
    required this.value,
    required this.isNumber,
    this.suffix,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, color: iconColor, size: 25.sp),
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
              Flexible(
                child: CustomText(
                  text: value,
                  fontSize: isNumber ? 28 : (value.length > 10 ? 15 : 20),
                  fontWeight: FontWeight.bold,
                  color: AppColors.black_03,
                  overflow: TextOverflow.visible,
                  textAlign: TextAlign.start,
                ),
              ),
              if (suffix != null)
                CustomText(
                  text: suffix!,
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
}
