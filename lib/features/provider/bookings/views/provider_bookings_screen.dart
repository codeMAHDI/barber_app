import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/global_widgets/custom_pill_tab_bar/custom_pill_tab_bar.dart';

import '../view_models/provider_bookings_controller.dart';
import 'components/requests_tab_view.dart';
import 'components/availability_tab_view.dart';
import 'components/upcoming_bookings_tab_view.dart';
import '../../membership/views/membership_content_view.dart';

class ProviderBookingsScreen extends StatelessWidget {
  const ProviderBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProviderBookingsController());

    final List<Widget> tabViews = [
      const RequestsTabView(),
      const AvailabilityTabView(),
      const UpcomingTabView(),
      const MembershipContentView(),
    ];

    return Obx(() => Scaffold(
          backgroundColor: const Color(0xFFF9F9FB),
          appBar: CustomRoyelAppbar(
            titleName: controller.screenTitle,
            leftIcon:
                false, // Optional: if we want a back button from here, but this is a main nav screen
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
