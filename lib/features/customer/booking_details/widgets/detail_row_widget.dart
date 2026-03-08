import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';

class DetailRowWidget extends StatelessWidget {
  final IconData icon;
  final String text;

  const DetailRowWidget({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.red, size: 22.sp),
        SizedBox(width: 12.w),
        CustomText(
          text: text,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.gery2,
        ),
      ],
    );
  }
}
