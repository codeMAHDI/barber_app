import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_images/app_images.dart';
import '../view_models/salon_details_controller.dart';

class SalonDetailsScreen extends StatelessWidget {
  const SalonDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SalonDetailsController());

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w,
            MediaQuery.of(context).padding.bottom > 0 ? 0 : 32.h),
        decoration: BoxDecoration(
          color: const Color(0xFFF9F9FB),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withAlpha(5),
              offset: const Offset(0, -5),
              blurRadius: 10,
            ),
          ],
        ),
        child: SafeArea(
          child: CustomButton(
            title: AppStrings.bookASeat,
            fillColor: AppColors.red,
            textColor: AppColors.white,
            borderRadius: 24.r,
            onTap: controller.bookSeat,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Obx(() => _buildHeader(context, controller.salonData)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),

                  // About Section
                  CustomText(
                    text: AppStrings.about,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.gery2,
                  ),
                  SizedBox(height: 12.h),
                  CustomText(
                    text:
                        "A premier destination for exclusive beauty treatments. Vanguard Studio combines artistic precision with luxury comfort to provide an unparalleled wellness experience in the heart of LA.",
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.greyShade,
                    maxLines: 5,
                  ),
                  SizedBox(height: 32.h),

                  // Services Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: AppStrings.services,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.gery2,
                      ),
                      CustomText(
                        text: AppStrings.viewAll,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.red,
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  _buildServiceItem("Signature Haircut", "30 min", "\$35"),
                  SizedBox(height: 12.h),
                  _buildServiceItem("Lash Fill", "60 min", "\$70"),
                  SizedBox(height: 12.h),
                  _buildServiceItem("Deep Conditioning", "45 min", "\$55"),
                  SizedBox(height: 32.h),

                  // Location Section
                  CustomText(
                    text: AppStrings.locationUppercase,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.gery2,
                  ),
                  SizedBox(height: 16.h),
                  Obx(() => _buildMapLocation(
                        controller.salonData['title'] ?? 'Vanguard Studio',
                        controller.salonData['location'] ?? 'Location',
                      )),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, Map<String, dynamic> data) {
    String imagePath = data['imagePath'] ?? AppImages.premiumBarberShop;
    String title = data['title'] ?? 'Stylist';
    String location = data['location'] ?? 'Location';
    String rating = data['rating'] ?? '5.0';

    return Stack(
      children: [
        // Top background image
        SizedBox(
          height: 320.h,
          width: double.infinity,
          child: Image.asset(
            imagePath,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: AppColors.gery2,
            ),
          ),
        ),

        // Back Button
        Positioned(
          top: 48.h,
          left: 16.w,
          child: GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: AppColors.white.withAlpha(150),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_back,
                color: AppColors.white,
                size: 24.sp,
              ),
            ),
          ),
        ),

        // Floating Info Card
        Container(
          margin: EdgeInsets.only(top: 280.h, left: 24.w, right: 24.w),
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(24.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.greyShade.withAlpha(20),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: CustomText(
                      text: title,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                      maxLines: 2,
                    ),
                  ),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: AppColors.red.withAlpha(20),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: CustomText(
                      text: AppStrings.premium,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: AppColors.red,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              CustomText(
                text: "WELLNESS & BEAUTY",
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.red,
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Icon(Icons.location_on_outlined,
                      color: AppColors.red, size: 16.sp),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: CustomText(
                      text: "$location, CA",
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gery2,
                    ),
                  ),
                  Container(
                    width: 4.w,
                    height: 4.w,
                    decoration: BoxDecoration(
                      color: AppColors.gery2.withAlpha(100),
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Icon(Icons.star_border, color: Colors.orange, size: 16.sp),
                  SizedBox(width: 4.w),
                  CustomText(
                    text: "$rating (128 reviews)",
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gery2,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildServiceItem(String name, String time, String price) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.gery2.withAlpha(20),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: name,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.black_03,
              ),
              SizedBox(height: 4.h),
              Row(
                children: [
                  Icon(Icons.access_time, color: AppColors.gery2, size: 14.sp),
                  SizedBox(width: 4.w),
                  CustomText(
                    text: time,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.gery2,
                  ),
                ],
              ),
            ],
          ),
          CustomText(
            text: price,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildMapLocation(String title, String location) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20.r),
          child: Image.asset(
            AppImages.mapimage,
            height: 180.h,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          bottom: 12.h,
          left: 12.w,
          right: 12.w,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(24.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withAlpha(20),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomText(
                  text: title,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black_03,
                ),
                SizedBox(height: 4.h),
                CustomText(
                  text: "$location, 824 S Los Angeles St, CA 90014",
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.greyShade,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
