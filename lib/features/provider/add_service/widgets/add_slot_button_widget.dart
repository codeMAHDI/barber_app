import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';

class AddSlotButtonWidget extends StatelessWidget {
  const AddSlotButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.add, color: AppColors.red, size: 20.sp),
          SizedBox(width: 8.w),
          CustomText(
            text: AppStrings.addSlot,
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppColors.red,
          ),
        ],
      ),
    );
  }
}
