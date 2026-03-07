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
      backgroundColor: const Color(0xFFF9F9FB),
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Obx(() => SalonHeader(
                data: Map<String, dynamic>.from(controller.salonData))),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),

                  // About Section
                  CustomText(
                    text: AppStrings.about,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.gery2,
                  ),
                  SizedBox(height: 12.h),
                  CustomText(
                    text:
                        "A premier destination for exclusive beauty treatments. Vanguard Studio combines artistic precision with luxury comfort to provide an unparalleled wellness experience in the heart of LA.",
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff4B5563),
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
                  SalonServiceItem(
                      name: "Signature Haircut", time: "30 min", price: "\$35"),
                  SizedBox(height: 12.h),
                  SalonServiceItem(
                      name: "Lash Fill", time: "60 min", price: "\$70"),
                  SizedBox(height: 12.h),
                  SalonServiceItem(
                      name: "Deep Conditioning", time: "45 min", price: "\$55"),
                  SizedBox(height: 32.h),

                  // Location Section
                  CustomText(
                    text: AppStrings.locationUppercase,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.gery2,
                  ),
                  SizedBox(height: 16.h),
                  Obx(() => SalonMapLocation(
                        title:
                            controller.salonData['title'] ?? 'Vanguard Studio',
                        location:
                            controller.salonData['location'] ?? 'Location',
                      )),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
