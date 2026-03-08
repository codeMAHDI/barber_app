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
    final otpController = TextEditingController();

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
                controller: otpController,
                length: 6, // Updated to 6 digits based on your request
              ),
              SizedBox(height: 32.h),
              CustomText(
                text: "${AppStrings.resendCodeIn}00:24",
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.gery2,
              ),
              SizedBox(height: 32.h),
              CustomButton(
                title: AppStrings.verify,
                fillColor: AppColors.red,
                textColor: AppColors.white,
                borderRadius: 12.r,
                onTap: controller.goToSetNewPassword,
              ),
              SizedBox(height: 32.h),
              Row(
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
                      // Handle resend
                    },
                    child: CustomText(
                      text: AppStrings.resend,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.lightBlue,
                    ),
                  ),
                ],
              ),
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
