import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_images/app_images.dart';

import '../view_models/onboarding_controller.dart';
import '../widgets/onboarding_widgets.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: const [
              OnboardingPage(
                logo: AppImages.logo,
                title: "Welcome to 2SEATS",
                subtitle:
                    "Find beauty services near you and book your seat in minutes",
                image: AppImages.onboarding1,
              ),
              OnboardingPage(
                logo: null,
                title: "Book Your Beauty Appointment",
                subtitle: "Choose your service and select an available time",
                image: AppImages.onboarding2,
              ),
              OnboardingPage(
                logo: null,
                title: "You're All Set!",
                subtitle:
                    "Get ready to explore the best beauty providers near you",
                image: AppImages.onboarding3,
                isLastPage: true,
              ),
            ],
          ),
          const OnboardingSkipButton(),
          const OnboardingDotNavigation(),
          const OnboardingNextButton(),
        ],
      ),
    );
  }
}
