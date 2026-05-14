import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/data/api/api_url.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_netwrok_image/custom_network_image.dart';


import 'package:barber_app/features/provider/add_service/models/availability_model.dart';

class ServiceCard extends StatelessWidget {
  final String title;
  final String category;
  final String location;
  final String rating;
  final String totalReviews;
  final List<AvailabilityModel> availability;
  final List<String> imageUrls;
  final VoidCallback onTap;

  const ServiceCard({
    super.key,
    required this.title,
    required this.category,
    required this.location,
    required this.rating,
    this.totalReviews = "0",
    required this.availability,
    required this.imageUrls,
    required this.onTap,
  });

  /// Build image URL from backend path
  String _buildFullImageUrl(String path) {
    if (path.startsWith('http')) return path;
    // baseUrl = "https://twoseats-backend.onrender.com/api/v1/"
    // We need: "https://twoseats-backend.onrender.com" + "/uploads/..."
    String base = ApiUrl.baseUrl.replaceAll("/api/v1/", "").replaceAll("/api/v1", "");
    return "$base$path";
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.greyShade.withAlpha(20),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            _buildImageSection(),

            // Content Section
            Padding(
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: title,
                    fontSize: 20,
                    maxLines: 2,
                    textAlign: TextAlign.start,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black_03,
                  ),
                  SizedBox(height: 4.h),
                  CustomText(
                    text: "$category • $location",
                    fontSize: 14,
                    maxLines: 2,
                    fontWeight: FontWeight.w400,
                    color: AppColors.greyShade,
                  ),
                  SizedBox(height: 8.h),

                  // Rating + Reviews Row
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 16.sp),
                      SizedBox(width: 4.w),
                      CustomText(
                        text: rating,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black_03,
                      ),
                      SizedBox(width: 4.w),
                      CustomText(
                        text: "($totalReviews reviews)",
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.greyShade,
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),

                  // Availability Section
                  _buildAvailabilitySection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Availability: Date on one line, slots below it
  Widget _buildAvailabilitySection() {
    if (availability.isEmpty) {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: AppColors.red.withAlpha(20),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: CustomText(
          text: "Availability: No slots",
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.red,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: availability.map((avail) {
        return Padding(
          padding: EdgeInsets.only(bottom: 8.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Date badge
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppColors.red.withAlpha(20),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.calendar_today, color: AppColors.red, size: 12.sp),
                    SizedBox(width: 6.w),
                    CustomText(
                      text: avail.date,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.red,
                    ),
                    SizedBox(width: 6.w),
                    CustomText(
                      text: "• ${avail.availableSeats} seats",
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppColors.red,
                    ),
                  ],
                ),
              ),
              if (avail.slots.isNotEmpty) ...[
                SizedBox(height: 6.h),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 6.h,
                  children: avail.slots.map((slot) {
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: AppColors.gery2.withAlpha(30)),
                      ),
                      child: Text(
                        "${slot.from} - ${slot.to}",
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black_03,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildImageSection() {
    if (imageUrls.isEmpty) {
      // No image placeholder
      return ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
        child: Container(
          height: 200.h,
          width: double.infinity,
          color: AppColors.gery2.withAlpha(30),
          child: Center(
            child: Icon(Icons.image_outlined, color: AppColors.greyShade, size: 48.sp),
          ),
        ),
      );
    }

    if (imageUrls.length == 1) {
      // Single image — full card width
      return Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
            ),
            child: CustomNetworkImage(
              imageUrl: _buildFullImageUrl(imageUrls[0]),
              height: 256.h,
              width: double.infinity,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
              ),
            ),
          ),
          _buildRatingBadge(),
        ],
      );
    }

    // Multiple images — grid layout
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.r),
            topRight: Radius.circular(16.r),
          ),
          child: SizedBox(
            height: 220.h,
            child: Row(
              children: [
                // Left: Main Image
                Expanded(
                  flex: 3,
                  child: CustomNetworkImage(
                    imageUrl: _buildFullImageUrl(imageUrls[0]),
                    height: 220.h,
                    width: double.infinity,
                  ),
                ),
                SizedBox(width: 2.w),
                // Right: Smaller Images
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      Expanded(
                        child: CustomNetworkImage(
                          imageUrl: _buildFullImageUrl(imageUrls[1]),
                          height: double.infinity,
                          width: double.infinity,
                        ),
                      ),
                      if (imageUrls.length > 2) ...[
                        SizedBox(height: 2.h),
                        Expanded(
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              CustomNetworkImage(
                                imageUrl: _buildFullImageUrl(imageUrls[2]),
                                height: double.infinity,
                                width: double.infinity,
                              ),
                              if (imageUrls.length > 3)
                                Container(
                                  color: Colors.black.withAlpha(120),
                                  child: Center(
                                    child: CustomText(
                                      text: "+${imageUrls.length - 3}",
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.white,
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
          ),
        ),
        _buildRatingBadge(),
      ],
    );
  }

  Widget _buildRatingBadge() {
    return Positioned(
      top: 12.h,
      right: 12.w,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.star, color: Colors.orange, size: 16.sp),
            SizedBox(width: 4.w),
            CustomText(
              text: rating,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.black_03,
            ),
          ],
        ),
      ),
    );
  }
}
