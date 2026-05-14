import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text_field/custom_text_field.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';

import '../view_models/marketplace_controller.dart';
import '../widgets/filter_chip_widget.dart';
import '../widgets/service_card.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});



  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MarketplaceController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: "Marketplace",
      ),
      body: Column(
        children: [
          // Fixed top section: Search + Filter Chips
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                SizedBox(height: 10.h),
                // Search Bar
                CustomTextField(
                  hintText: "Search",
                  fillColor: AppColors.white,
                  fieldBorderRadius: 24.r,
                  fieldBorderColor: AppColors.gery2.withAlpha(30),
                  prefixIcon: Icon(Icons.search, color: AppColors.greyShade),
                  inputTextStyle:
                      TextStyle(color: AppColors.black_03, fontSize: 14.sp),
                  hintStyle:
                      TextStyle(color: AppColors.gery2, fontSize: 16.sp),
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
              ],
            ),
          ),

          // Dynamic Content
          Expanded(
            child: Obx(() {
              if (controller.isFirstLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.red),
                );
              }

              // Empty state
              if (controller.serviceList.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search_off_rounded,
                          color: AppColors.greyShade, size: 64.sp),
                      SizedBox(height: 16.h),
                      Text(
                        "No services available",
                        style: TextStyle(
                          color: AppColors.greyShade,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              }


              // Service List
              return ListView.separated(
                controller: controller.scrollController,
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                itemCount: controller.serviceList.length +
                    (controller.hasNextData.value ? 1 : 0),
                separatorBuilder: (_, __) => SizedBox(height: 20.h),
                itemBuilder: (context, index) {
                  // Load more indicator at the bottom
                  if (index == controller.serviceList.length) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      child: const Center(
                        child: CircularProgressIndicator(color: AppColors.red),
                      ),
                    );
                  }

                  final service = controller.serviceList[index];
                  final businessName =
                      service.selectBusiness?.shopOrBusinessName ?? "Unknown";
                  final category =
                      service.selectBusiness?.category ?? "Service";
                  final location =
                      service.selectBusiness?.location ?? "";
                  final rating =
                      (service.selectBusiness?.avgRating ?? 0).toStringAsFixed(1);
                  final totalReviews =
                      (service.selectBusiness?.totalReviews ?? 0).toString();
                  return ServiceCard(
                    title: businessName,
                    category: category,
                    location: location,
                    rating: rating,
                    totalReviews: totalReviews,
                    availability: service.availability,
                    imageUrls: service.serviceImages,
                    onTap: () {
                      Get.toNamed(AppRoutes.salonDetailsScreen, arguments: {
                        'title': businessName,
                        'category': category,
                        'location': location,
                        'rating': rating,
                        'serviceId': service.id,
                      });
                    },
                  );
                },
              );
            }),
          ),

        ],
      ),
    );
  }
}
