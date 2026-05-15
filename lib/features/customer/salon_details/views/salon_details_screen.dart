import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import '../view_models/salon_details_controller.dart';
import '../widgets/salon_header.dart';
import '../widgets/salon_service_item.dart';
import '../widgets/salon_map_location.dart';

class SalonDetailsScreen extends StatelessWidget {
  const SalonDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SalonDetailsController());

    return Scaffold(
      backgroundColor: AppColors.background,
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
      body: Obx(() {
        // Full screen loader
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.red),
          );
        }

        final service = controller.serviceData.value;
        if (service == null) {
          return const Center(
            child: Text("Service not found"),
          );
        }

        final description = service.selectBusiness?.description ?? 
            "No description available.";
        final serviceName = service.serviceName ?? "Service";
        final serviceDuration = service.serviceDuration ?? "--";
        final servicePrice = "\$${service.servicePrice?.toStringAsFixed(0) ?? '0'}";
        final title = service.selectBusiness?.shopOrBusinessName ?? "Service";
        final location = service.selectBusiness?.location ?? "Location";
        final lat = double.tryParse(service.selectBusiness?.latitude ?? "0") ?? 0;
        final lng = double.tryParse(service.selectBusiness?.longitude ?? "0") ?? 0;

        return SingleChildScrollView(
          child: Column(
            children: [
              // Premium Header with images & info card
              SalonHeader(service: service),

              // Content below header (compensate for the -30.h transform)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Transform.translate(
                  offset: Offset(0, -14.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // About Section
                      CustomText(
                        text: AppStrings.about,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.gery2,
                      ),
                      SizedBox(height: 12.h),
                      CustomText(
                        text: description,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff4B5563),
                        maxLines: 20,
                        textAlign: TextAlign.start,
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
                      Obx(() => SalonServiceItem(
                        name: serviceName,
                        time: "$serviceDuration min",
                        price: servicePrice,
                        isSelected: controller.selectedServiceId.value == service.id,
                        onTap: () => controller.selectService(service.id!),
                      )),
                      SizedBox(height: 32.h),

                      // Location Section
                      CustomText(
                        text: AppStrings.locationUppercase,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.gery2,
                      ),
                      SizedBox(height: 16.h),
                      SalonMapLocation(
                        title: title,
                        location: location,
                        latitude: lat,
                        longitude: lng,
                      ),
                      SizedBox(height: 32.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
