import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';

class TermsOfConditionsScreen extends StatelessWidget {
  const TermsOfConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.termsOfConditions,
        leftIcon: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          children: List.generate(5, (index) => _buildDummyTermItem(index + 1)),
        ),
      ),
    );
  }

  Widget _buildDummyTermItem(int index) {
    return Padding(
      padding: EdgeInsets.only(bottom: 24.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: "$index. ",
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.black_03,
          ),
          Expanded(
            child: CustomText(
              text: AppStrings.dummyTerms,
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.black_03,
              maxLines: 5,
            ),
          ),
        ],
      ),
    );
  }
}
