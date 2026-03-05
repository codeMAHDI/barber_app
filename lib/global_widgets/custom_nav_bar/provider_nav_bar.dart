import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_icons/app_icons.dart';
import 'package:barber_app/features/provider/home/views/provider_home_screen.dart';
import 'package:barber_app/features/customer/my_bookings/views/my_bookings_screen.dart';
import 'package:barber_app/features/profile/views/profile_screen.dart';

import 'provider_nav_controller.dart';

class ProviderNavBar extends StatelessWidget {
  const ProviderNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProviderNavController());

    final List<Widget> screens = [
      const ProviderHomeScreen(),
      const MyBookingsScreen(),
      const Scaffold(
          body: Center(
              child: Text(
                  'Service coming soon'))), // Placeholder for Service screen
      const ProfileScreen(),
    ];

    return Scaffold(
      body: Obx(() => screens[controller.selectedIndex.value]),
      bottomNavigationBar: Obx(() {
        return Container(
          decoration: BoxDecoration(
            border: Border(
                top:
                    BorderSide(color: AppColors.gery2.withAlpha(50), width: 1)),
          ),
          child: BottomNavigationBar(
            currentIndex: controller.selectedIndex.value,
            onTap: controller.changeIndex,
            selectedItemColor: AppColors.red,
            unselectedItemColor: AppColors.gery2,
            backgroundColor: AppColors.white,
            selectedLabelStyle:
                const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
            unselectedLabelStyle:
                const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            items: [
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: SvgPicture.asset(
                    AppIcons.home,
                    colorFilter: ColorFilter.mode(
                        controller.selectedIndex.value == 0
                            ? AppColors.red
                            : AppColors.gery2,
                        BlendMode.srcIn),
                  ),
                ),
                label: 'HOME',
              ),
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: SvgPicture.asset(
                    AppIcons.bookings,
                    colorFilter: ColorFilter.mode(
                        controller.selectedIndex.value == 1
                            ? AppColors.red
                            : AppColors.gery2,
                        BlendMode.srcIn),
                  ),
                ),
                label: 'BOOKINGS',
              ),
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: SvgPicture.asset(
                    AppIcons.service,
                    colorFilter: ColorFilter.mode(
                        controller.selectedIndex.value == 2
                            ? AppColors.red
                            : AppColors.gery2,
                        BlendMode.srcIn),
                  ),
                ),
                label: 'SERVICE',
              ),
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: SvgPicture.asset(
                    AppIcons.profile,
                    colorFilter: ColorFilter.mode(
                        controller.selectedIndex.value == 3
                            ? AppColors.red
                            : AppColors.gery2,
                        BlendMode.srcIn),
                  ),
                ),
                label: 'PROFILE',
              ),
            ],
          ),
        );
      }),
    );
  }
}
