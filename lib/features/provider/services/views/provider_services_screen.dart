import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/global_widgets/custom_text_field/custom_text_field.dart';
import 'package:barber_app/global_widgets/custom_pill_tab_bar/custom_pill_tab_bar.dart';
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
        rightIconData: Icons.more_vert,
        rightOnTap: controller.onMoreOptionsTapped,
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
              hintStyle: TextStyle(color: AppColors.gery2,fontSize: 14),
              fillColor: AppColors.white,
              fieldBorderColor: AppColors.gery2.withAlpha(50),
              prefixIcon: Icon(Icons.search, color: AppColors.red, size: 24.sp),
              fieldBorderRadius: 24.r,
            ),
          ),

          // Categories Tab Bar
          Obx(() => CustomPillTabBar(
                tabs: controller.categories,
                selectedIndex: controller.selectedTabIndex.value,
                onTabSelected: controller.onTabChanged,
              )),
          SizedBox(height: 16.h),

          // Services List
          Expanded(
            child: Obx(() {
              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
                physics: const BouncingScrollPhysics(),
                itemCount: controller.allServices.length,
                itemBuilder: (context, index) {
                  final service = controller.allServices[index];
                  return ServiceCard(
                    price: service.price,
                    duration: service.duration,
                    serviceName: service.serviceName,
                    category: service.category,
                    location: service.location,
                    description: service.description,
                    imagePath: service.imagePath,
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
