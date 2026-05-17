import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/global_widgets/custom_pill_tab_bar/custom_pill_tab_bar.dart';

import '../../../../core/theme/app_colors.dart';
import '../view_models/provider_bookings_controller.dart';
import '../widgets/requests_tab_view.dart';
import '../widgets/availability_tab_view.dart';
import '../widgets/upcoming_bookings_tab_view.dart';

import 'package:barber_app/global_widgets/custom_nav_bar/provider_nav_controller.dart';

class ProviderBookingsScreen extends StatelessWidget {
  const ProviderBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProviderBookingsController());

    final List<Widget> tabViews = [
      const RequestsTabView(),
      const AvailabilityTabView(),
      const UpcomingTabView(),
    ];

    return Obx(() => Scaffold(
          backgroundColor: AppColors.background,
          appBar: CustomRoyelAppbar(
            titleName: controller.screenTitle,
            leftIcon: true,
            leftOnTap: () {
              if (Get.isRegistered<ProviderNavController>()) {
                Get.find<ProviderNavController>().changeIndex(0);
              }
            },
          ),
          body: Column(
            children: [
              // The Pill Tab Bar
              CustomPillTabBar(
                tabs: controller.tabs,
                selectedIndex: controller.selectedTabIndex.value,
                onTabSelected: controller.onTabChanged,
              ),
              SizedBox(height: 8.h),

              // The Selected Tab View
              Expanded(
                child: tabViews[controller.selectedTabIndex.value],
              ),
            ],
          ),
        ));
  }
}
