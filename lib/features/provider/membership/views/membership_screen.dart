import 'package:flutter/material.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import 'membership_content_view.dart';

class MembershipScreen extends StatelessWidget {
  const MembershipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.membership,
        leftIcon: true,
      ),
      body: const MembershipContentView(),
    );
  }
}
