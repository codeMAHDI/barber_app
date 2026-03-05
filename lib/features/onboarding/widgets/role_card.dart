import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';

class RoleCard extends StatelessWidget {
  const RoleCard({
    super.key,
    required this.title,
    required this.description,
    required this.iconPath,
    required this.onTap,
  });

  final String title;
  final String description;
  final String iconPath; // changed from IconData to String for AppIcons
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 24.h),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.gery2.withAlpha(76), width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withAlpha(5),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            iconPath.endsWith('.svg')
                ? SvgPicture.asset(iconPath, width: 40.sp, height: 40.sp)
                : Image.asset(iconPath, width: 40.sp, height: 40.sp),
            SizedBox(height: 16.h),
            CustomText(
              text: title,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.black_03,
            ),
            SizedBox(height: 8.h),
            CustomText(
              text: description,
              textAlign: TextAlign.center,
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.greyShade,
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }
}
