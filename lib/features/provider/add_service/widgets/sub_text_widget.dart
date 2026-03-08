import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';

class SubTextWidget extends StatelessWidget {
  final String text;

  const SubTextWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 8.h),
      child: CustomText(
        text: text,
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: AppColors.greyShade,
      ),
    );
  }
}
