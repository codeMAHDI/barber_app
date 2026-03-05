import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_images/app_images.dart';
import '../view_models/profile_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      backgroundColor: AppColors.white,
     appBar: CustomRoyelAppbar(titleName: AppStrings.myProfile,),
      // appBar: AppBar(
      //   backgroundColor: AppColors.white,
      //   elevation: 0,
      //   leading: Get.previousRoute.isNotEmpty
      //       ? IconButton(
      //           icon: const Icon(Icons.arrow_back, color: AppColors.black),
      //           onPressed: () => Get.back(),
      //         )
      //       : const SizedBox.shrink(),
      //   title: CustomText(
      //     text: ,
      //     fontSize: 18,
      //     fontWeight: FontWeight.bold,
      //     color: AppColors.red,
      //   ),
      // ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 24.h),
            Row(
              children: [
                CircleAvatar(
                  radius: 40.r,
                  backgroundImage:
                      AssetImage(AppImages.imgPng), // using dummy image
                ),
                SizedBox(width: 16.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: AppStrings.dummyUserName,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                    ),
                    SizedBox(height: 4.h),
                    CustomText(
                      text: AppStrings.dummyUserRole,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.greyShade,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 32.h),
            CustomText(
              text: AppStrings.profileInformation,
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.black_03,
            ),
            SizedBox(height: 16.h),
            _buildProfileOption(
              icon: Icons.person_outline,
              title: AppStrings.editProfile,
              onTap: controller.navigateToEditProfile,
            ),
            SizedBox(height: 16.h),
            _buildProfileOption(
              icon: Icons.settings_outlined,
              title: AppStrings.accountSettings,
              onTap: controller.navigateToAccountSettings,
            ),
            SizedBox(height: 16.h),
            _buildProfileOption(
              icon: Icons.notifications_none_outlined,
              title: AppStrings.notification,
              onTap: () {
                // Implement Notification
                Get.snackbar("Notice", "Notification screen coming soon");
              },
            ),
            SizedBox(height: 16.h),
            _buildLogoutOption(
              icon: Icons.logout,
              title: AppStrings.logout,
              onTap: controller.showLogoutDialog,
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: const Color(0xFFFAFAFA),
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withAlpha(10),
              offset: const Offset(0, 2),
              blurRadius: 4,
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.black_03, size: 24.sp),
            SizedBox(width: 16.w),
            Expanded(
              child: CustomText(
                text: title,
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.black_03,
              ),
            ),
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: AppColors.red,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(Icons.arrow_forward_ios,
                  color: AppColors.white, size: 14.sp),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: const Color(0xFFFAFAFA),
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withAlpha(10),
              offset: const Offset(0, 2),
              blurRadius: 4,
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.black_03, size: 24.sp),
            SizedBox(width: 16.w),
            Expanded(
              child: CustomText(
                text: title,
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
