import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import '../view_models/my_bookings_controller.dart';
import 'booking_card_widget.dart';

class UpcomingListWidget extends StatelessWidget {
  const UpcomingListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MyBookingsController>();

    return Obx(() {
      if (controller.isFirstLoading.value) {
        return const Center(child: CircularProgressIndicator(color: AppColors.red));
      }

      if (controller.bookingList.isEmpty) {
        return Center(
          child: CustomText(
            text: "No bookings found",
            fontSize: 16,
            color: AppColors.gery2,
          ),
        );
      }

      return ListView.builder(
        controller: controller.scrollController,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        itemCount: controller.bookingList.length + (controller.isLoadMoreRunning.value ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < controller.bookingList.length) {
            final booking = controller.bookingList[index];
            return BookingCardWidget(booking: booking);
          } else {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: const Center(child: CircularProgressIndicator(color: AppColors.red)),
            );
          }
        },
      );
    });
  }
}
