import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_icons/app_icons.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import '../widgets/role_card.dart';

class SelectRoleScreen extends StatelessWidget {
  const SelectRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.black_03),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20.h),
              CustomText(
                text: AppStrings.selectYourRole,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.black_03,
              ),
              SizedBox(height: 8.h),
              CustomText(
                text: AppStrings.chooseHowYoulluseHostigo,
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.greyShade,
              ),
              SizedBox(height: 48.h),
              RoleCard(
                title: "Consumer",
                description:
                    "A user who discovers trusted service providers, books services easily.",
                iconPath: AppIcons.consumer,
                onTap: () {
                  Get.toNamed(AppRoutes.authScreen, arguments: 'customer');
                },
              ),
              RoleCard(
                title: "Service Provider",
                description:
                    "A professional who offers services, manages availability.",
                iconPath: AppIcons.serviceProvider, // From AppIcons
                onTap: () {
                  Get.toNamed(AppRoutes.authScreen, arguments: 'provider');
                },
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}
