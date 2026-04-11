import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_images/app_images.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/global_widgets/custom_pin_code/custom_pin_code.dart';
import '../../view_models/auth_controller.dart';

class VerifyOtpScreen extends StatelessWidget {
  const VerifyOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 100.h),
              Image.asset(
                AppImages.logo,
                width: 160.w,
                height: 160.h,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 64.h),
              CustomText(
                text: AppStrings.verifyOtp,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.black_03,
              ),
              SizedBox(height: 16.h),
              CustomText(
                text: AppStrings.verifyOtpDesc,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.greyShade,
                textAlign: TextAlign.center,
                maxLines: 3,
              ),
              SizedBox(height: 48.h),
              CustomPinCode(
                controller: controller.otpController,
                length: 4, // 4-digit verification code from backend
              ),
              SizedBox(height: 32.h),
              Obx(() => controller.timerSeconds.value > 0
                  ? CustomText(
                      text: "${AppStrings.resendCodeIn}00:${controller.timerSeconds.value.toString().padLeft(2, '0')}",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.gery2,
                    )
                  : const SizedBox.shrink()),
              SizedBox(height: 32.h),
              Obx(() => CustomButton(
                    title: controller.isVerifying.value ? "Verifying..." : AppStrings.verify,
                    fillColor: AppColors.red,
                    textColor: AppColors.white,
                    borderRadius: 12.r,
                    onTap: () {
                      if (controller.isVerifying.value) return;
                      controller.handleVerifyOtp();
                    },
                  )),
              SizedBox(height: 32.h),
              Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: AppStrings.didntReceiveCode,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black_03,
                  ),
                  GestureDetector(
                    onTap: () {
                      if (controller.timerSeconds.value == 0) {
                        controller.handleResendOtp();
                      }
                    },
                    child: CustomText(
                      text: AppStrings.resend,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: controller.timerSeconds.value == 0
                          ? AppColors.lightBlue
                          : AppColors.greyShade, // Dim if timer is not zero
                    ),
                  ),
                ],
              )),
              SizedBox(height: 32.h),
              GestureDetector(
                onTap: controller.returnToLogin,
                child: CustomText(
                  text: AppStrings.backToLogin,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.lightBlue,
                ),
              ),
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }
}
