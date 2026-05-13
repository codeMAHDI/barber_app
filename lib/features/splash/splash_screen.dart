import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_images/app_images.dart';
import 'package:barber_app/utils/helper/token_manager/token_manager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1500));

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
        CurvedAnimation(
            parent: _animationController, curve: Curves.easeOutBack));

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _animationController, curve: Curves.easeIn));

    _animationController.forward().then((value) {
      Future.delayed(const Duration(milliseconds: 800), () async {
        bool hasToken = await TokenManager.hasToken();
        if (hasToken) {
          String role = await TokenManager.getRole();
          if (role == 'consumer' || role == 'customer') {
            Get.offAllNamed(AppRoutes.customerNavBar);
          } else {
            bool isBusinessCreated = await TokenManager.isBusinessCreated();
            bool isFoundedMember = await TokenManager.isFoundedMember();
            
            if (!isBusinessCreated) {
              Get.offAllNamed(AppRoutes.buildProfileScreen);
            } else if (!isFoundedMember) {
              Get.offAllNamed(AppRoutes.membershipScreen);
            } else {
              Get.offAllNamed(AppRoutes.providerNavBar);
            }
          }
        } else {
          Get.offAllNamed(AppRoutes.onboardingScreen);
        }
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          AppColors.white, // Or use a dark sophisticated color if suitable
      body: Center(
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Opacity(
                opacity: _fadeAnimation.value,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      AppImages.logo,
                      width: 400.w,
                      height: 400,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(height: 24.h),
                    SizedBox(
                      width: 45.w,
                      height: 45.w,
                      child: CircularProgressIndicator(
                        color: AppColors.red,
                        strokeWidth: 4,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
