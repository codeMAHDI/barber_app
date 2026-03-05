import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/utils/app_images/app_images.dart';
import 'package:barber_app/global_widgets/custom_text_field/custom_text_field.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';

import '../widgets/filter_chip_widget.dart';
import '../widgets/service_card.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F9FB),
        elevation: 0,
        title: CustomText(
          text: "Marketplace",
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.black_03,
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none_rounded,
                color: AppColors.black_03),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.h),
            // Search Bar
            CustomTextField(
              hintText: "Search lashes, barber, nails...",
              fillColor: AppColors.white,
              fieldBorderRadius: 24.r,
              fieldBorderColor: AppColors.gery2.withAlpha(30),
              prefixIcon: Icon(Icons.search, color: AppColors.greyShade),
              inputTextStyle:
                  TextStyle(color: AppColors.black_03, fontSize: 14.sp),
              hintStyle: TextStyle(color: AppColors.gery2, fontSize: 14.sp),
              isDens: true,
            ),
            SizedBox(height: 16.h),

            // Filter Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  FilterChipWidget(
                      label: "Service", isSelected: true, onTap: () {}),
                  SizedBox(width: 12.w),
                  FilterChipWidget(
                      label: "Price", isSelected: false, onTap: () {}),
                  SizedBox(width: 12.w),
                  FilterChipWidget(
                      label: "Distance", isSelected: false, onTap: () {}),
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // Item Cards
            ServiceCard(
              title: "The Grooming Lounge",
              category: "Barber",
              location: "New York",
              rating: "4.9",
              nextAvailable: "2:00 PM",
              imagePath: AppImages.premiumBarberShop,
              onTap: () {
                Get.toNamed(AppRoutes.salonDetailsScreen, arguments: {
                  'title': "The Grooming Lounge",
                  'category': "Barber",
                  'location': "New York",
                  'rating': "4.9",
                  'imagePath': AppImages.premiumBarberShop,
                });
              },
            ),
            SizedBox(height: 20.h),

            ServiceCard(
              title: "Pure Polish Studio",
              category: "Lashes",
              location: "Brooklyn",
              rating: "4.7",
              nextAvailable: "3:30 PM",
              imagePath: AppImages.luxuryNailSalon,
              onTap: () {
                Get.toNamed(AppRoutes.salonDetailsScreen, arguments: {
                  'title': "Pure Polish Studio",
                  'category': "Lashes",
                  'location': "Brooklyn",
                  'rating': "4.7",
                  'imagePath': AppImages.luxuryNailSalon,
                });
              },
            ),
            SizedBox(height: 20.h),

            ServiceCard(
              title: "Obsidian Esthetics",
              category: "Lashes",
              location: "Brooklyn",
              rating: "5.0",
              nextAvailable: "5:15 PM",
              imagePath: AppImages.elegantHairSalon,
              onTap: () {
                Get.toNamed(AppRoutes.salonDetailsScreen, arguments: {
                  'title': "Obsidian Esthetics",
                  'category': "Lashes",
                  'location': "Brooklyn",
                  'rating': "5.0",
                  'imagePath': AppImages.elegantHairSalon,
                });
              },
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
