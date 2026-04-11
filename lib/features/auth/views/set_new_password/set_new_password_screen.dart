import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_images/app_images.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/global_widgets/custom_text_field/custom_text_field.dart';
import '../../view_models/auth_controller.dart';

class SetNewPasswordScreen extends StatelessWidget {
  const SetNewPasswordScreen({super.key});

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
                text: AppStrings.setNewPassword,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.black_03,
              ),
              SizedBox(height: 16.h),
              CustomText(
                text: AppStrings.passwordMustHave,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.greyShade,
                textAlign: TextAlign.center,
                maxLines: 2,
              ),
              SizedBox(height: 48.h),
              Align(
                alignment: Alignment.centerLeft,
                child: CustomText(
                  text: AppStrings.newPassword,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black_03,
                ),
              ),
              SizedBox(height: 8.h),
              CustomTextField(
                textEditingController: controller.passwordController,
                hintText: AppStrings.enterPassword,
                fillColor: AppColors.white,
                fieldBorderRadius: 12.r,
                fieldBorderColor: AppColors.gery2.withAlpha(50),
                isPassword: true,
                prefixIcon:
                    const Icon(Icons.lock_outline, color: AppColors.greyShade),
                inputTextStyle:
                    TextStyle(color: AppColors.black_03, fontSize: 14.sp),
                hintStyle: TextStyle(color: AppColors.gery2, fontSize: 14.sp),
              ),
              SizedBox(height: 24.h),
              Align(
                alignment: Alignment.centerLeft,
                child: CustomText(
                  text: AppStrings.confirmNewPassword,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black_03,
                ),
              ),
              SizedBox(height: 8.h),
              CustomTextField(
                textEditingController: controller.confirmPasswordController,
                hintText: AppStrings.enterPassword,
                fillColor: AppColors.white,
                fieldBorderRadius: 12.r,
                fieldBorderColor: AppColors.gery2.withAlpha(50),
                isPassword: true,
                prefixIcon:
                    const Icon(Icons.lock_outline, color: AppColors.greyShade),
                inputTextStyle:
                    TextStyle(color: AppColors.black_03, fontSize: 14.sp),
                hintStyle: TextStyle(color: AppColors.gery2, fontSize: 14.sp),
              ),
              SizedBox(height: 32.h),
              Obx(() => CustomButton(
                title: controller.isResettingPassword.value ? "Updating..." : AppStrings.updatePassword,
                fillColor: AppColors.red,
                textColor: AppColors.white,
                borderRadius: 12.r,
                onTap: () {
                  if (controller.isResettingPassword.value) return;
                  controller.handleUpdatePassword();
                },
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
