import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_text_field/custom_text_field.dart';

class PasswordFieldWidget extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController? controller;

  const PasswordFieldWidget({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: label,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.black_03,
        ),
        SizedBox(height: 8.h),
        CustomTextField(
          textEditingController: controller,
          hintText: hint,
          hintStyle: TextStyle(fontSize: 14, color: AppColors.gery2),
          fillColor: AppColors.white,
          isPassword: true,
        ),
      ],
    );
  }
}
