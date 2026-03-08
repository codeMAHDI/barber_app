import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'booking_card_widget.dart';

class HistoryListWidget extends StatelessWidget {
  const HistoryListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: AppStrings.history.toUpperCase(),
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.gery2,
          ),
          SizedBox(height: 16.h),
          BookingCardWidget(
            title: AppStrings.radiantYoga,
            subtitle: AppStrings.advancedVinyasa,
            dateTime: "Oct 12, 2023 • 18:00",
            iconColor: const Color(0xFFE6B89C), // Peach from image
            iconLetter: "R",
            isUpcoming: false,
          ),
        ],
      ),
    );
  }
}
