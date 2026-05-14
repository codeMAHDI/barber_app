import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/data/api/api_url.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_netwrok_image/custom_network_image.dart';

import 'package:barber_app/features/customer/home/models/service_model.dart';

class SalonHeader extends StatelessWidget {
  final ServiceModel service;

  const SalonHeader({super.key, required this.service});

  String _buildFullImageUrl(String path) {
    if (path.startsWith('http')) return path;
    String base = ApiUrl.baseUrl.replaceAll("/api/v1/", "").replaceAll("/api/v1", "");
    return "$base$path";
  }

  @override
  Widget build(BuildContext context) {
    final images = service.serviceImages;
    final title = service.selectBusiness?.shopOrBusinessName ?? "Service";
    final category = service.selectBusiness?.category ?? "";
    final location = service.selectBusiness?.location ?? "";
    final rating = (service.selectBusiness?.avgRating ?? 0).toStringAsFixed(1);
    final totalReviews = (service.selectBusiness?.totalReviews ?? 0).toString();

    return Column(
      children: [
        // Image Section with back button
        Stack(
          clipBehavior: Clip.none,
          children: [
            // Image(s)
            _buildImageSection(images),

            // Gradient overlay at top for status bar
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 100.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withAlpha(120),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // Back Button
            Positioned(
              top: MediaQuery.of(context).padding.top + 8.h,
              left: 16.w,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(220),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(30),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(Icons.arrow_back_ios_new, color: AppColors.black_03, size: 18.sp),
                ),
              ),
            ),

            // Share Button
            Positioned(
              top: MediaQuery.of(context).padding.top + 8.h,
              right: 16.w,
              child: Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(220),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(30),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(Icons.favorite_border, color: AppColors.red, size: 18.sp),
              ),
            ),
          ],
        ),

        // Info Card
        Transform.translate(
          offset: Offset(0, -30.h),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20.w),
            padding: EdgeInsets.all(24.r),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(28.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(15),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title + Status
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: title,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppColors.black_03,
                        maxLines: 2,
                        textAlign: TextAlign.start,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: AppColors.red,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.verified, color: Colors.white, size: 14.sp),
                          SizedBox(width: 4.w),
                          Text(
                            "ACTIVE",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6.h),

                // Category tag
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColors.red.withAlpha(15),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    category.toUpperCase(),
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.red,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
                SizedBox(height: 16.h),

                // Divider
                Container(
                  height: 1,
                  color: AppColors.gery2.withAlpha(25),
                ),
                SizedBox(height: 16.h),

                // Location & Rating Row
                Row(
                  children: [
                    // Location
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(6.r),
                            decoration: BoxDecoration(
                              color: AppColors.red.withAlpha(15),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Icon(Icons.location_on, color: AppColors.red, size: 16.sp),
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: CustomText(
                              text: location,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: AppColors.greyShade,
                              maxLines: 2,
                              textAlign: TextAlign.start,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    // Rating
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF8EC),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: Colors.orange.withAlpha(40)),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.star_rounded, color: Colors.orange, size: 18.sp),
                          SizedBox(width: 4.w),
                          Text(
                            rating,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.black_03,
                            ),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            "($totalReviews)",
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.greyShade,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildImageSection(List<String> images) {
    if (images.isEmpty) {
      return Container(
        height: 300.h,
        width: double.infinity,
        color: AppColors.gery2.withAlpha(40),
        child: Center(
          child: Icon(Icons.image_outlined, color: AppColors.greyShade, size: 64.sp),
        ),
      );
    }

    if (images.length == 1) {
      return CustomNetworkImage(
        imageUrl: _buildFullImageUrl(images[0]),
        height: 320.h,
        width: double.infinity,
      );
    }

    // Multiple images — grid layout
    return SizedBox(
      height: 300.h,
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: CustomNetworkImage(
              imageUrl: _buildFullImageUrl(images[0]),
              height: 300.h,
              width: double.infinity,
            ),
          ),
          SizedBox(width: 2.w),
          Expanded(
            flex: 2,
            child: Column(
              children: [
                Expanded(
                  child: CustomNetworkImage(
                    imageUrl: _buildFullImageUrl(images[1]),
                    height: double.infinity,
                    width: double.infinity,
                  ),
                ),
                if (images.length > 2) ...[
                  SizedBox(height: 2.h),
                  Expanded(
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CustomNetworkImage(
                          imageUrl: _buildFullImageUrl(images[2]),
                          height: double.infinity,
                          width: double.infinity,
                        ),
                        if (images.length > 3)
                          Container(
                            color: Colors.black.withAlpha(120),
                            child: Center(
                              child: Text(
                                "+${images.length - 3}",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
