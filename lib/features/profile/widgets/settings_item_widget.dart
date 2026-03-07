import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';

class SettingsItemWidget extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;

  const SettingsItemWidget({
    super.key,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: CustomText(
        text: title,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: isDestructive ? AppColors.red : AppColors.black_03,
        textAlign: TextAlign.start,
      ),
      trailing: isDestructive
          ? null
          : Icon(Icons.arrow_forward_ios, color: AppColors.gery2, size: 20.sp),
      onTap: onTap,
    );
  }
}
