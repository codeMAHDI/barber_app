import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'booking_card_widget.dart';

class UpcomingListWidget extends StatelessWidget {
  const UpcomingListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: AppStrings.currentBookings,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.gery2,
          ),
          SizedBox(height: 16.h),
          BookingCardWidget(
            title: AppStrings.sereneSpa,
            subtitle: AppStrings.deepTissueMassage,
            dateTime: "Oct 24, 2023 • 14:00",
            iconColor: const Color(0xFF1B2A3B), // Dark blue from image
            iconLetter: "S",
            isUpcoming: true,
          ),
          SizedBox(height: 16.h),
          BookingCardWidget(
            title: AppStrings.elitePerformance,
            subtitle: AppStrings.personalTraining,
            dateTime: "Oct 28, 2023 • 09:30",
            iconColor: const Color(0xFFF6A444), // Orange from image
            iconLetter: "E",
            isUpcoming: true,
          ),
        ],
      ),
    );
  }
}
