import 'package:flutter/material.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';

class DayHeaderWidget extends StatelessWidget {
  final String day;
  final String date;
  final bool isFaded;

  const DayHeaderWidget({
    super.key,
    required this.day,
    required this.date,
    this.isFaded = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          text: day,
          fontSize: 20,
          fontWeight: FontWeight.w900,
          color: isFaded ? AppColors.greyShade : AppColors.black_03,
        ),
        CustomText(
          text: date,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: isFaded ? AppColors.red.withAlpha(150) : AppColors.red,
        ),
      ],
    );
  }
}
