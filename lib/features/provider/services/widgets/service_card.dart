import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_netwrok_image/custom_network_image.dart';

class ServiceCard extends StatelessWidget {
  final String price;
  final String duration;
  final String serviceName;
  final String category;
  final String location;
  final String description;
  final String imagePath;
  final VoidCallback? onTap;

  const ServiceCard({
    super.key,
    required this.price,
    required this.duration,
    required this.serviceName,
    required this.category,
    required this.location,
    required this.description,
    required this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withAlpha(5),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Price and Duration
                  Row(
                    children: [
                      CustomText(
                        text: "$price • $duration",
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.red,
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),

                  // Service Name
                  CustomText(
                    text: serviceName,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    maxLines: 4,
                    color: AppColors.black_03,
                  ),
                  SizedBox(height: 10.h),

                  // Category and Location
                  CustomText(
                    text: "$category • $location",
                    fontSize: 14,
                    maxLines: 10,
                    textAlign: TextAlign.start,
                    fontWeight: FontWeight.w500,
                    color: AppColors.greyShade,
                  ),
                  SizedBox(height: 12.h),

                  // Description
                  CustomText(
                    text: description,
                    fontSize: 14,
                    textAlign: TextAlign.start,
                    fontWeight: FontWeight.w400,
                    color: AppColors.gery2,
                    maxLines: 20,
                  ),
                ],
              ),
            ),
            SizedBox(width: 16.w),

            // Image
            if (imagePath.startsWith('http') || imagePath.contains('/uploads'))
              CustomNetworkImage(
                imageUrl: imagePath,
                height: 100.w,
                width: 100.w,
                boxShape: BoxShape.circle,
              )
            else
              ClipOval(
                child: Image.asset(
                  imagePath.isNotEmpty ? imagePath : "assets/images/onboarding1.png",
                  width: 80.w,
                  height: 80.w,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Image.asset(
                    "assets/images/onboarding1.png",
                    width: 80.w,
                    height: 80.w,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
