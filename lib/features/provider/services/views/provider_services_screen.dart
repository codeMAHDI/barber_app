import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/global_widgets/custom_text_field/custom_text_field.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import '../view_models/provider_services_controller.dart';
import '../widgets/service_card.dart';

import 'package:barber_app/global_widgets/custom_nav_bar/provider_nav_controller.dart';

class ProviderServicesScreen extends StatelessWidget {
  const ProviderServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProviderServicesController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.ourServices,
        titleColor: AppColors.black_03,
        leftIcon: true,
        leftOnTap: () {
          if (Get.isRegistered<ProviderNavController>()) {
            Get.find<ProviderNavController>().changeIndex(0);
          }
        },
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: CustomTextField(
              textEditingController: controller.searchController,
              hintText: AppStrings.searchForAService,
              hintStyle: const TextStyle(color: AppColors.gery2, fontSize: 14),
              fillColor: AppColors.white,
              fieldBorderColor: AppColors.gery2.withAlpha(50),
              prefixIcon: Icon(Icons.search, color: AppColors.red, size: 24.sp),
              fieldBorderRadius: 24.r,
            ),
          ),

          // Services List with dynamic loaders and pagination
          Expanded(
            child: Obx(() {
              if (controller.isFirstLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.red),
                );
              }

              final services = controller.filteredServices;

              if (services.isEmpty) {
                return const Center(
                  child: CustomText(
                    text: "No services found",
                    color: AppColors.gery2,
                    fontSize: 16,
                  ),
                );
              }

              return ListView.builder(
                controller: controller.scrollController,
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: services.length + (controller.isLoadMoreRunning.value ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index >= services.length) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      child: const Center(
                        child: CircularProgressIndicator(color: AppColors.red),
                      ),
                    );
                  }

                  final service = services[index];
                  final price = "\$${service.servicePrice?.toStringAsFixed(0) ?? '0'}";
                  final duration = "${service.serviceDuration ?? '0'} min";
                  final imagePath = service.serviceImages != null && service.serviceImages!.isNotEmpty
                      ? controller.buildImageUrl(service.serviceImages![0])
                      : "";

                  return ServiceCard(
                    price: price,
                    duration: duration,
                    serviceName: service.serviceName ?? "",
                    category: service.serviceType ?? service.selectBusiness?.category ?? "",
                    location: service.selectBusiness?.location ?? "",
                    description: service.selectBusiness?.description ?? "",
                    imagePath: imagePath,
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.onAddServiceTapped,
        backgroundColor: AppColors.red,
        shape: const CircleBorder(),
        child: Icon(Icons.add, color: AppColors.white, size: 30.sp),
      ),
    );
  }
}
