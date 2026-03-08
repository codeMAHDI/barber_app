import 'package:flutter/material.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';

class SectionTitleWidget extends StatelessWidget {
  final String title;

  const SectionTitleWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text: title,
      fontSize: 12,
      fontWeight: FontWeight.bold,
      color: AppColors.black_03,
    );
  }
}
