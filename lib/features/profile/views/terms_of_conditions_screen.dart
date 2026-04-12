import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import '../view_models/profile_controller.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';

class TermsOfConditionsScreen extends StatelessWidget {
  const TermsOfConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();
    
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.termsOfConditions,
        leftIcon: true,
      ),
      body: Obx(() {
        if (controller.isLoadingLegalDoc.value) {
          return const Center(child: CircularProgressIndicator(color: AppColors.red));
        }
        
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: HtmlWidget(
            controller.legalDocContent.value.isEmpty 
                ? "No content available." 
                : controller.legalDocContent.value,
          ),
        );
      }),
    );
  }
}
