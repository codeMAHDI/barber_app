import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_images/app_images.dart';
import 'package:barber_app/data/api/api_url.dart';
import '../../../core/app_routes/app_routes.dart';
import '../view_models/profile_controller.dart';
import '../widgets/profile_option_widget.dart';
import '../widgets/logout_option_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.myProfile,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.red),
          );
        }
        final profile = controller.profileData.value;
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),
              Row(
                children: [
                  Container(
                    width: 96.w,
                    height: 96.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: (profile?.image != null && profile!.image!.isNotEmpty)
                            ? NetworkImage("${ApiUrl.imageUrl}${profile.image}") as ImageProvider
                            : const AssetImage(AppImages.imgPng),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: profile?.userName ?? AppStrings.dummyUserName,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black_03,
                      ),
                      SizedBox(height: 4.h),
                      CustomText(
                        text: profile?.email ?? AppStrings.dummyUserRole,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.greyShade,
                      ),
                      if (profile?.phone != null && profile!.phone!.isNotEmpty) ...[
                        SizedBox(height: 4.h),
                        CustomText(
                          text: profile.phone!,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.greyShade,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              CustomText(
                text: AppStrings.profileInformation,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.black_03,
              ),
              SizedBox(height: 16.h),
              if (profile?.role == 'provider') ...[
                if (profile?.isBusinessCreated == false)
                  ProfileOptionWidget(
                    icon: Icons.storefront,
                    title: "Add Business",
                    onTap: () => Get.toNamed(AppRoutes.buildProfileScreen),
                  )
                else
                  ProfileOptionWidget(
                    icon: Icons.storefront,
                    title: "Edit Business",
                    onTap: () => Get.toNamed(AppRoutes.buildProfileScreen),
                  ),
                SizedBox(height: 16.h),
              ],
              ProfileOptionWidget(
                icon: Icons.person,
                title: AppStrings.editProfile,
                onTap: controller.navigateToEditProfile,
              ),
              SizedBox(height: 16.h),
              ProfileOptionWidget(
                icon: Icons.settings,
                title: AppStrings.accountSettings,
                onTap: controller.navigateToAccountSettings,
              ),
              SizedBox(height: 16.h),
              LogoutOptionWidget(
                icon: Icons.logout,
                title: AppStrings.logout,
                onTap: controller.showLogoutDialog,
              ),
              SizedBox(height: 40.h),
            ],
          ),
        );
      }),
    );
  }
}
