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
  final String? originalPrice;
  final String? saveAmountText;
  final String buttonText;
  final VoidCallback onButtonTap;
  final List<String> features;
  final bool isButtonRed;
  final bool isSelected;
  final bool isActivePlan;
  final bool isLoading;
  final VoidCallback onCardTap;

  const MembershipCard({
    super.key,
    required this.title,
    this.topRightBadge,
    required this.price,
    this.priceSubtitle = "/ monthly",
    this.originalPrice,
    this.saveAmountText,
    required this.buttonText,
    required this.onButtonTap,
    required this.features,
    this.isButtonRed = true,
    this.isSelected = false,
    this.isActivePlan = false,
    this.isLoading = false,
    required this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onCardTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(24.r),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: isSelected ? AppColors.red : Colors.grey.shade300,
                width: 1.5,
              ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              CustomText(
                text: title,
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: const Color(0xFF0F172A), // Dark blue/slate color
              ),
              SizedBox(height: 12.h),

              // Price Row
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  CustomText(
                    text: price,
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFF0F172A),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 6.h, left: 4.w),
                    child: CustomText(
                      text: priceSubtitle,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gery2,
                    ),
                  ),
                ],
              ),
              
              // Discount Row
              if (originalPrice != null || saveAmountText != null)
                Padding(
                  padding: EdgeInsets.only(top: 8.h),
                  child: Row(
                    children: [
                      if (originalPrice != null)
                        Text(
                          originalPrice!,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.gery2.withOpacity(0.6),
                            decoration: TextDecoration.lineThrough,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      if (originalPrice != null && saveAmountText != null)
                        SizedBox(width: 8.w),
                      if (saveAmountText != null)
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: CustomText(
                            text: saveAmountText!,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade700,
                          ),
                        ),
                    ],
                  ),
                ),
              SizedBox(height: 24.h),

              // Features
              ...features.map((feature) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 14.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(2.r),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.red, width: 2),
                        ),
                        child: Icon(
                          Icons.check,
                          color: AppColors.red,
                          size: 14.sp,
                          weight: 900,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: CustomText(
                          text: feature,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF334155),
                          textAlign: TextAlign.left,
                        ),
                      ),
                    ],
                  ),
                );
              }),

              SizedBox(height: 24.h),

              // Subscribe/Trial Button
              GestureDetector(
                onTap: (isActivePlan || isLoading) ? null : onButtonTap,
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: isLoading ? 8.h : 14.h),
                  decoration: BoxDecoration(
                    color: isActivePlan ? Colors.green.shade600 : (isButtonRed ? AppColors.red : AppColors.white),
                    border: isActivePlan ? null : (isButtonRed ? null : Border.all(color: AppColors.red)),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Center(
                    child: isLoading 
                      ? SizedBox(
                          height: 24.h,
                          width: 24.h,
                          child: CircularProgressIndicator(
                            color: isButtonRed ? AppColors.white : AppColors.red,
                            strokeWidth: 3,
                          ),
                        )
                      : CustomText(
                          text: isActivePlan ? "Current Plan" : buttonText,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isActivePlan ? AppColors.white : (isButtonRed ? AppColors.white : AppColors.red),
                        ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Overlapping Badge Top Right (Best Value or Active Plan)
        if (isActivePlan || (isSelected && topRightBadge != null))
          Positioned(
            top: -14.h,
            right: 24.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: isActivePlan ? Colors.green.shade600 : AppColors.red,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isActivePlan ? Icons.check_circle : Icons.workspace_premium, 
                    color: AppColors.white, 
                    size: 14.sp
                  ),
                  SizedBox(width: 4.w),
                  CustomText(
                    text: isActivePlan ? "Active Plan" : topRightBadge!,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ],
              ),
            ),
          ),
      ],
    ),
    );
  }
}
