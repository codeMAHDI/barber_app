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

          // Bronze Card
          MembershipCard(
            title: AppStrings.bronze,
            topRightBadge: AppStrings.freeTrial,
            price: "\$0",
            buttonText: AppStrings.start14DayTrial,
            onButtonTap: controller.onTrialTapped,
            isButtonRed: false,
            features: [
              MembershipFeature(title: AppStrings.basicProfileVisibility),
              MembershipFeature(title: AppStrings.standardLeadResponse),
              MembershipFeature(
                  title: AppStrings.verifiedBadge, isAvailable: false),
            ],
          ),
          SizedBox(height: 16.h),

          // Silver Card
          MembershipCard(
            title: AppStrings.silver,
            price: "\$25",
            buttonText: AppStrings.subscribeNow,
            onButtonTap: controller.onSubscribeTapped,
            isButtonRed: true,
            features: [
              MembershipFeature(title: AppStrings.increasedSearchVisibility),
              MembershipFeature(title: AppStrings.essentialMarketingTools),
              MembershipFeature(title: AppStrings.emailSupport),
            ],
          ),
          SizedBox(height: 16.h),

          // Gold Card (Recommended)
          MembershipCard(
            title: AppStrings.gold,
            price: "\$40",
            buttonText: AppStrings.getPriorityAccess,
            onButtonTap: controller.onPriorityAccessTapped,
            isRecommended: true,
            isButtonRed: true,
            features: [
              MembershipFeature(title: AppStrings.priorityVisibility),
              MembershipFeature(title: AppStrings.advancedLeadAnalytics),
              MembershipFeature(title: AppStrings.customProfileBrandedPage),
              MembershipFeature(title: AppStrings.instantChatWithLeads),
            ],
          ),
          SizedBox(height: 16.h),

          // Platinum Card
          MembershipCard(
            title: AppStrings.platinum,
            topRightBadge: AppStrings.elite,
            price: "\$65",
            buttonText: AppStrings.joinTheElite,
            onButtonTap: controller.onJoinEliteTapped,
            isButtonRed: false,
            isFlatButton: true,
            features: [
              MembershipFeature(title: AppStrings.maximumGlobalExposure),
              MembershipFeature(title: AppStrings.dedicatedAccountManager),
              MembershipFeature(title: AppStrings.earlyAccessToBetaFeatures),
              MembershipFeature(title: AppStrings.zeroBookingCommissions),
            ],
          ),
          SizedBox(height: 32.h),

          // Verified Badge promotional card
          VerifiedBadgeCard(
            onLearnMoreTap: controller.onLearnMoreTapped,
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }
}
