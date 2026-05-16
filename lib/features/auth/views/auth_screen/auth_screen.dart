import 'dart:io';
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
import '../../widgets/auth_toggle_buttons.dart';
import '../../widgets/auth_form_container.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 60.h),
              Image.asset(
                AppImages.logo,
                width: 160.w,
                height: 160.h,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 48.h),
              Obx(() => AuthToggleButtons(
                    isSignIn: controller.isSignInScreen.value,
                    onTap: controller.toggleScreen,
                  )),
              SizedBox(height: 32.h),
              Obx(() => AuthFormContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!controller.isSignInScreen.value) ...[
                          CustomText(
                            text: AppStrings.fullName,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                          SizedBox(height: 8.h),
                          CustomTextField(
                            textEditingController: controller.nameController,
                            hintText: AppStrings.enterYourName,
                            fillColor: AppColors.white,
                            fieldBorderRadius: 12.r,
                            prefixIcon: const Icon(Icons.person_outline,
                                color: AppColors.greyShade),
                            inputTextStyle: TextStyle(
                                color: AppColors.black_03, fontSize: 14.sp),
                            hintStyle: TextStyle(
                                color: AppColors.gery2, fontSize: 14.sp),
                          ),
                          SizedBox(height: 16.h),
                        ],
                        CustomText(
                          text: AppStrings.emailOrPhone,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.white,
                        ),
                        SizedBox(height: 8.h),
                        CustomTextField(
                          textEditingController: controller.emailController,
                          hintText: AppStrings.enterEmailOrPhone,
                          fillColor: AppColors.white,
                          fieldBorderRadius: 12.r,
                          keyboardType: TextInputType.emailAddress,
                          prefixIcon: const Icon(Icons.email_outlined,
                              color: AppColors.greyShade),
                          inputTextStyle: TextStyle(
                              color: AppColors.black_03, fontSize: 14.sp),
                          hintStyle: TextStyle(
                              color: AppColors.gery2, fontSize: 14.sp),
                        ),
                        SizedBox(height: 16.h),
                        CustomText(
                          text: AppStrings.password,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.white,
                        ),
                        SizedBox(height: 8.h),
                        CustomTextField(
                          textEditingController: controller.passwordController,
                          hintText: controller.isSignInScreen.value
                              ? AppStrings.enterPassword
                              : AppStrings.createStrongPassword,
                          fillColor: AppColors.white,
                          fieldBorderRadius: 12.r,
                          isPassword: true,
                          prefixIcon: const Icon(Icons.lock_outline,
                              color: AppColors.greyShade),
                          inputTextStyle: TextStyle(
                              color: AppColors.black_03, fontSize: 14.sp),
                          hintStyle: TextStyle(
                              color: AppColors.gery2, fontSize: 14.sp),
                        ),
                        if (!controller.isSignInScreen.value) ...[
                          SizedBox(height: 16.h),
                          CustomText(
                            text: AppStrings.confirmPassword,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                          SizedBox(height: 8.h),
                          CustomTextField(
                            textEditingController: controller.confirmPasswordController,
                            hintText: AppStrings.retypePassword,
                            fillColor: AppColors.white,
                            fieldBorderRadius: 12.r,
                            isPassword: true,
                            prefixIcon: const Icon(Icons.lock_outline,
                                color: AppColors.greyShade),
                            inputTextStyle: TextStyle(
                                color: AppColors.black_03, fontSize: 14.sp),
                            hintStyle: TextStyle(
                                color: AppColors.gery2, fontSize: 14.sp),
                          ),
                          if (controller.selectedRole.value == 'provider' || controller.selectedRole.value == 'serviceProvider') ...[
                            SizedBox(height: 16.h),
                            CustomText(
                              text: "License Image",
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: AppColors.white,
                            ),
                            SizedBox(height: 8.h),
                            GestureDetector(
                              onTap: controller.pickLicenseImage,
                              child: Container(
                                width: double.infinity,
                                height: 202.h,
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(color: AppColors.greyShade, width: 1),
                                ),
                                child: Obx(() => controller.selectedLicenseImage.value == null
                                    ? Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.upload_file, color: AppColors.gery2, size: 40.sp),
                                          SizedBox(height: 8.h),
                                          CustomText(
                                            text: "Tap to upload license image",
                                            color: AppColors.gery2,
                                            fontSize: 14,
                                          )
                                        ],
                                      )
                                    : ClipRRect(
                                        borderRadius: BorderRadius.circular(12.r),
                                        child: Image.file(
                                          controller.selectedLicenseImage.value!,
                                          fit: BoxFit.contain,
                                          width: double.infinity,
                                        ),
                                      )),
                              ),
                            ),
                          ],
                        ],
                      ],
                    ),
                  )),
              SizedBox(height: 32.h),
              Obx(() {
                bool isLoading = controller.isSignInScreen.value 
                    ? controller.isLoggingIn.value 
                    : controller.isSubmitting.value;
                return CustomButton(
                    title: isLoading 
                        ? "Loading..." // Basic fallback if CustomButton doesn't have an isLoading param
                        : (controller.isSignInScreen.value
                            ? AppStrings.continueTxt
                            : AppStrings.createAccount),
                    fillColor: AppColors.red,
                    textColor: AppColors.white,
                    borderRadius: 12.r,
                    onTap: () {
                      if (isLoading) return; // Prevent double taps

                      if (controller.isSignInScreen.value) {
                        controller.handleSignIn();
                      } else {
                        controller.handleCreateAccount();
                      }
                    },
                  );
              }),
              SizedBox(height: 24.h),
              Obx(() => controller.isSignInScreen.value
                  ? GestureDetector(
                      onTap: controller.goToForgotPassword,
                      child: CustomText(
                        text: AppStrings.forgotPasswordQ,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black_03,
                      ),
                    )
                  : const SizedBox.shrink()),
              SizedBox(height: 48.h),
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.greyShade,
                      fontWeight: FontWeight.w500,
                    ),
                    children: [
                      const TextSpan(text: AppStrings.byContinuingYouAgree),
                      TextSpan(
                        text: AppStrings.terms,
                        style: const TextStyle(fontWeight: FontWeight.w500,color: AppColors.termsColor),
                      ),
                      const TextSpan(text: AppStrings.and),
                      TextSpan(
                        text: AppStrings.privacyPolicy,
                        style: const TextStyle(fontWeight: FontWeight.w500,color: AppColors.termsColor),
                      ),
                    ],
                  ),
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
