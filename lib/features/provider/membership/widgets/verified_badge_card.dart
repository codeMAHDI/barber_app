import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';

class VerifiedBadgeCard extends StatelessWidget {
  final VoidCallback onLearnMoreTap;

  const VerifiedBadgeCard({super.key, required this.onLearnMoreTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0EB), // Light reddish/peach background
        borderRadius: BorderRadius.circular(32.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.red.withAlpha(20),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          // Icon Circle
          Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: AppColors.red,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.red.withAlpha(50),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Icon(Icons.verified_outlined,
                color: AppColors.white, size: 32.sp),
          ),
          SizedBox(height: 16.h),

          // Title
          CustomText(
            text: "Get the Verified Badge",
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.black_03,
          ),
          SizedBox(height: 8.h),

          // Description with rich text
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: TextStyle(
                fontFamily: 'Manrope', // Assuming app font
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.greyShade,
              ),
              children: [
                const TextSpan(text: "Verified providers see an average "),
                TextSpan(
                  text: "85%\nincrease",
                  style: TextStyle(
                    color: AppColors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const TextSpan(
                    text:
                        " in customer trust and a 2x higher\nconversion rate on leads."),
              ],
            ),
          ),
          SizedBox(height: 24.h),

          // Action Button
          GestureDetector(
            onTap: onLearnMoreTap,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(
                  text: "LEARN MORE ABOUT VERIFICATION",
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.red,
                ),
                SizedBox(width: 4.w),
                Icon(Icons.arrow_forward, color: AppColors.red, size: 14.sp),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
