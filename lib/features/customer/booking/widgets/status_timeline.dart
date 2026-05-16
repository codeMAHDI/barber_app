import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../global_widgets/custom_text/custom_text.dart';
import '../../../../utils/app_strings/app_strings.dart';
import '../view_models/booking_status_controller.dart';
import 'package:flutter/material.dart';

class StatusTimeline extends StatelessWidget {
  const StatusTimeline({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BookingStatusController>();
    
    return Column(
      children: [
        // Requested Node
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  padding: EdgeInsets.all(4.r),
                  decoration: const BoxDecoration(
                    color: AppColors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check, color: AppColors.white, size: 12.sp),
                ),
                Container(
                  width: 2.w,
                  height: 30.h,
                  color: AppColors.red,
                ),
              ],
            ),
            SizedBox(width: 16.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: AppStrings.requested,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.red,
                ),
                SizedBox(height: 4.h),
                Obx(() => CustomText(
                  text: controller.formatRequestedTime(controller.booking.value['createdAt']),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.gery2,
                )),
              ],
            ),
          ],
        ),

        // Confirmed Node
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                border:
                    Border.all(color: AppColors.gery2.withAlpha(100), width: 2),
              ),
            ),
            SizedBox(width: 16.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: AppStrings.confirmed,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.gery2,
                ),
                SizedBox(height: 4.h),
                CustomText(
                  text: AppStrings.waitingForProvider,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.gery2.withAlpha(150),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
