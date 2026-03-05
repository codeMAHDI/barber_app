import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';

class OnboardingController extends GetxController {
  final pageController = PageController();
  RxInt currentIndex = 0.obs;

  void updatePageIndicator(int index) {
    currentIndex.value = index;
  }

  void dotNavigationClick(int index) {
    currentIndex.value = index;
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void nextPage() {
    if (currentIndex.value == 2) {
      Get.toNamed(AppRoutes.selectRoleScreen);
    } else {
      int page = currentIndex.value + 1;
      pageController.animateToPage(
        page,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void skipPage() {
    // Changed Get.offAllNamed to Get.toNamed so the back button works on SelectRoleScreen
    Get.toNamed(AppRoutes.selectRoleScreen);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
