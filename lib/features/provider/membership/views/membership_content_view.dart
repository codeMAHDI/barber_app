import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';

import '../view_models/membership_controller.dart';
import '../widgets/membership_card.dart';
import '../widgets/verified_badge_card.dart';

class MembershipContentView extends StatelessWidget {
  const MembershipContentView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MembershipController());

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator(color: AppColors.red));
      }

      if (controller.isFoundedMember.value) {
        return _buildFoundedMemberView();
      }

      return SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          children: [
            // Header Content
            CustomText(
              text: AppStrings.upgradeYourImpact,
              fontSize: 30,
              fontWeight: FontWeight.w900,
              color: AppColors.black_03,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: CustomText(
                text: AppStrings.upgradeYourImpactDesc,
                fontSize: 14,
                maxLines: 10,
                fontWeight: FontWeight.w600,
                color: AppColors.greyShade,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 32.h),

            // Dynamic Subscription List
            ...controller.subscriptionList.map((plan) {
              bool isFree = plan.price == 0;
              return Padding(
                padding: EdgeInsets.only(bottom: 32.h),
                child: MembershipCard(
                  title: plan.planName ?? "Plan",
                  topRightBadge: isFree ? null : "Best Value",
                  price: "\$${plan.discountPrice ?? plan.price ?? 0}",
                  priceSubtitle: "/ ${plan.billingCycle ?? 'monthly'}",
                  originalPrice: (!isFree && plan.price != plan.discountPrice) ? "\$${plan.price}" : null,
                  saveAmountText: (!isFree && plan.price != null && plan.discountPrice != null && plan.price! > plan.discountPrice!) 
                      ? "Save \$${(plan.price! - plan.discountPrice!).toStringAsFixed(2)}" 
                      : null,
                  buttonText: isFree ? "Start Free Trial" : "Subscribe Now",
                  onButtonTap: () => isFree ? controller.onTrialTapped(plan) : controller.onSubscribeTapped(plan),
                  isButtonRed: !isFree,
                  isSelected: controller.selectedPlanId.value == plan.id,
                  isActivePlan: controller.activePlanId.value == plan.id,
                  isLoading: controller.subscribingPlanId.value == plan.id,
                  onCardTap: () => controller.selectPlan(plan.id ?? ""),
                  features: plan.features ?? [],
                ),
              );
            }),

            SizedBox(height: 16.h),
            // Verified Badge promotional card
            VerifiedBadgeCard(
              onLearnMoreTap: () => Get.snackbar("Verification", "Learn more about Verification..."),
            ),
            SizedBox(height: 32.h),
          ],
        ),
      );
    });
  }

  Widget _buildFoundedMemberView() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.workspace_premium, size: 80.sp, color: AppColors.red),
          SizedBox(height: 16.h),
          CustomText(
            text: "Founding Member",
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: AppColors.black_03,
          ),
          SizedBox(height: 12.h),
          CustomText(
            text: "Thank you for being one of our earliest supporters. You have lifetime access to premium features.",
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.greyShade,
            textAlign: TextAlign.center,
            maxLines: 4,
          ),
          SizedBox(height: 40.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(24.r),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.red, AppColors.red.withOpacity(0.8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.red.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                )
              ],
            ),
            child: Column(
              children: [
                Icon(Icons.stars, color: Colors.yellowAccent, size: 48.sp),
                SizedBox(height: 16.h),
                CustomText(
                  text: "LIFETIME ACCESS",
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppColors.white,
                ),
                SizedBox(height: 8.h),
                CustomText(
                  text: "No hidden fees. No expiration.",
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.white.withOpacity(0.8),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

