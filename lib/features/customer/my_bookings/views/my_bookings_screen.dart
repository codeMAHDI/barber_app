import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/global_widgets/custom_tab_selected/custom_tab_bar.dart';

import '../view_models/my_bookings_controller.dart';
import '../widgets/upcoming_list_widget.dart';
import '../widgets/history_list_widget.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
    Get.put(MyBookingsController());

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FB),
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.myBookings,
        leftIcon: true,
      ),
      body: Column(
        children: [
          // TabBar
          Container(
            padding: EdgeInsets.only(top: 10.h),
            child: Obx(() => CustomTabBar(
                  tabs: [
                    AppStrings.upcoming,
                    AppStrings.history,
                  ],
                  selectedIndex: controller.selectedTabIndex.value,
                  onTabSelected: controller.changeTab,
                  selectedColor: AppColors.red,
                  unselectedColor: AppColors.gery2.withAlpha(150),
                  activeTextColor: AppColors.black_03,
                  isPadding: true,
                )),
          ),
          // TabBarView
          Expanded(
            child: Obx(
              () => controller.selectedTabIndex.value == 0
                  ? const UpcomingListWidget()
                  : const HistoryListWidget(),
            ),
          ),
        ],
      ),
    );
  }
}
