import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_images/app_images.dart';

class SalonHeader extends StatelessWidget {
  final Map<String, dynamic> data;

  const SalonHeader({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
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
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black_03,
                      maxLines: 10,
                      textAlign: TextAlign.start,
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
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.red,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              CustomText(
                text: "WELLNESS & BEAUTY",
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.red,
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Icon(Icons.location_on_outlined,
                      color: AppColors.red, size: 18.sp),
                  SizedBox(width: 4.w),
                  CustomText(
                    text: "$location, CA",
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.gery2,
                  ),
                  Expanded(
                    child: Container(
                      width: 4.w,
                      height: 4.w,
                      decoration: BoxDecoration(
                        color: AppColors.gery2.withAlpha(100),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Icon(Icons.star_border, color: Colors.orange, size: 18.sp),
                  SizedBox(width: 4.w),
                  CustomText(
                    text: "$rating (128 reviews)",
                    fontSize: 14,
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
}
