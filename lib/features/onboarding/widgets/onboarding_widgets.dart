import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import '../view_models/onboarding_controller.dart';

class OnboardingSkipButton extends StatelessWidget {
  const OnboardingSkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 60.h,
      right: 20.w,
      child: TextButton(
        onPressed: () => Get.find<OnboardingController>().skipPage(),
        child: CustomText(
          text: AppStrings.skip,
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.gery2,
        ),
      ),
    );
  }
}

class OnboardingDotNavigation extends StatelessWidget {
  const OnboardingDotNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OnboardingController>();
    return Positioned(
      top: 75.h,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(3, (index) {
          return Obx(() {
            final isActive = controller.currentIndex.value == index;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              height: 6.h,
              width: isActive ? 24.w : 6.w,
              decoration: BoxDecoration(
                color: isActive ? AppColors.red : AppColors.gery2,
                borderRadius: BorderRadius.circular(10.r),
              ),
            );
          });
        }),
      ),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    this.logo,
    this.isLastPage = false,
  });

  final String image;
  final String title;
  final String subtitle;
  final String? logo;
  final bool isLastPage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          if (logo != null) ...[
            SizedBox(height: 120.h),
            logo!.endsWith('.svg')
                ? SvgPicture.asset(logo!,
                    width: 180.w, height: 180.h, fit: BoxFit.contain)
                : Image.asset(logo!,
                    width: 180.w, height: 180.h, fit: BoxFit.contain),
            SizedBox(height: 32.h),
            CustomText(
              text: title,
              textAlign: TextAlign.center,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.red,
              maxLines: 2,
            ),
            SizedBox(height: 16.h),
            CustomText(
              text: subtitle,
              textAlign: TextAlign.center,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.black_03,
              maxLines: 3,
            ),
            SizedBox(height: 48.h),
            Expanded(
              child: image.endsWith('.svg')
                  ? SvgPicture.asset(image,
                      fit: BoxFit.contain, width: double.infinity)
                  : Image.asset(image,
                      fit: BoxFit.contain, width: double.infinity),
            ),
          ] else ...[
            SizedBox(height: 120.h),
            Expanded(
              child: image.endsWith('.svg')
                  ? SvgPicture.asset(image,
                      fit: BoxFit.contain, width: double.infinity)
                  : Image.asset(image,
                      fit: BoxFit.contain, width: double.infinity),
            ),
            SizedBox(height: 48.h),
            CustomText(
              text: title,
              textAlign: TextAlign.center,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.red,
              maxLines: 2,
            ),
            SizedBox(height: 16.h),
            CustomText(
              text: subtitle,
              textAlign: TextAlign.center,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.black_03,
              maxLines: 3,
            ),
          ],
          SizedBox(height: 140.h),
        ],
      ),
    );
  }
}

class OnboardingNextButton extends StatelessWidget {
  const OnboardingNextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OnboardingController>();

    return Positioned(
      bottom: 50.h,
      left: 24.w,
      right: 24.w,
      child: Obx(() {
        final isLastPage = controller.currentIndex.value == 2;
        return CustomButton(
          title: isLastPage ? AppStrings.getStarted : AppStrings.continueTxt,
          onTap: () => controller.nextPage(),
          fillColor: AppColors.red,
          textColor: AppColors.white,
          isBorder: false,
          borderRadius: 12.r,
          fontSize: 18,
        );
      }),
    );
  }
}
