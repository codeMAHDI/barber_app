import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';

import '../view_models/add_service_controller.dart';

class ServiceSuccessScreen extends StatelessWidget {
  const ServiceSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AddServiceController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: Get.back, // This assumes back just pops one screen to availability
            icon: Icon(Icons.close, color: AppColors.black_03, size: 30.sp),
          ),
          SizedBox(width: 16.w),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          children: [
            SizedBox(height: 64.h), // Spacing

            // Checkmark Icon Container
            Container(
              padding: EdgeInsets.all(24.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.red,
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.red.withAlpha(50),
                    blurRadius: 40,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: Icon(
                Icons.check,
                color: AppColors.red,
                size: 80.sp,
              ),
            ),
            SizedBox(height: 40.h),

            // Titles
            CustomText(
              text: AppStrings.serviceIsLive,
              fontSize: 36,
              fontWeight: FontWeight.w900,
              color: AppColors.black_03,
            ),
            SizedBox(height: 16.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: CustomText(
                text: AppStrings.yourServiceHasBeenSuccessfullyPublished,
                fontSize: 18,
                fontWeight: FontWeight.w400,
                maxLines: 20,
                color: AppColors.greyShade.withAlpha(130),
                textAlign: TextAlign.center,
              ),
            ),

            const Spacer(),

            // Back to Dashboard Button
            CustomButton(
              onTap: controller.onBackToDashboard,
              title: AppStrings.backToDashboard,
              fillColor: AppColors.red,
              textColor: AppColors.white,
              fontSize: 18,
              borderRadius: 100,
            ),
            SizedBox(height: 16.h),

            // View Service List Button
            CustomButton(
              onTap: controller.onViewServiceList,
              title: AppStrings.viewServiceList,
              fillColor: Colors.transparent,
              textColor: AppColors.red,
              borderRadius: 100,
              fontSize: 18,
              isBorder: true,
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }
}
