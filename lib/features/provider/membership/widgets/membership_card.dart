import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';

class MembershipFeature {
  final String title;
  final bool isAvailable;
  final IconData? icon;

  MembershipFeature({required this.title, this.isAvailable = true, this.icon});
}

class MembershipCard extends StatelessWidget {
  final String title;
  final String? topRightBadge;
  final String price;
  final String priceSubtitle;
  final String buttonText;
  final VoidCallback onButtonTap;
  final List<MembershipFeature> features;
  final bool isRecommended;
  final bool isButtonRed;
  final bool isFlatButton;

  const MembershipCard({
    super.key,
    required this.title,
    this.topRightBadge,
    required this.price,
    this.priceSubtitle = "/mo",
    required this.buttonText,
    required this.onButtonTap,
    required this.features,
    this.isRecommended = false,
    this.isButtonRed = true,
    this.isFlatButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(24.r),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color:
                  isRecommended ? AppColors.red : AppColors.gery2.withAlpha(50),
              width: isRecommended ? 2 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title and top right badge
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    text: title.toUpperCase(),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black_03,
                  ),
                  if (topRightBadge != null)
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: AppColors.red.withAlpha(20),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: CustomText(
                        text: topRightBadge!.toUpperCase(),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: AppColors.red,
                      ),
                    ),
                ],
              ),
              SizedBox(height: 12.h),

              // Price
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  CustomText(
                    text: price,
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: AppColors.black_03,
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 6.h, left: 2.w),
                    child: CustomText(
                      text: priceSubtitle,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black_03,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),

              // Button
              GestureDetector(
                onTap: onButtonTap,
                child: isFlatButton
                    ? Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        color: Colors.transparent,
                        child: Center(
                          child: CustomText(
                            text: buttonText,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppColors.black_03,
                          ),
                        ),
                      )
                    : Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        decoration: BoxDecoration(
                          color: isButtonRed
                              ? AppColors.red
                              : const Color(0xFFF2F2F2),
                          borderRadius: BorderRadius.circular(24.r),
                        ),
                        child: Center(
                          child: CustomText(
                            text: buttonText,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: isButtonRed
                                ? AppColors.white
                                : AppColors.black_03,
                          ),
                        ),
                      ),
              ),
              SizedBox(height: 24.h),

              // Features
              ...features.map((feature) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: Row(
                    children: [
                      Icon(
                        feature.isAvailable
                            ? Icons.check_circle_outline
                            : Icons.cancel_outlined,
                        color: feature.isAvailable
                            ? AppColors.red
                            : AppColors.gery2.withAlpha(150),
                        size: 16.sp,
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: CustomText(
                          text: feature.title,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: feature.isAvailable
                              ? AppColors.black_03
                              : AppColors.gery2.withAlpha(150),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),

        // Recommended Overlapping Badge
        if (isRecommended)
          Positioned(
            top: -12.h,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppColors.red,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: CustomText(
                  text: "RECOMMENDED",
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
