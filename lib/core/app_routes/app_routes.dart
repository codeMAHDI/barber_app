import 'package:get/get.dart';
import 'package:barber_app/features/splash/splash_screen.dart';
import 'package:barber_app/features/onboarding/views/onboarding_screen.dart';
import 'package:barber_app/features/onboarding/views/select_role_screen.dart';
import 'package:barber_app/features/auth/views/auth_screen/auth_screen.dart';
import 'package:barber_app/features/auth/views/forgot_password/forgot_password_screen.dart';
import 'package:barber_app/features/auth/views/verify_otp/verify_otp_screen.dart';
import 'package:barber_app/features/auth/views/set_new_password/set_new_password_screen.dart';
import 'package:barber_app/global_widgets/custom_nav_bar/customer_nav_bar.dart';
import 'package:barber_app/features/customer/salon_details/views/salon_details_screen.dart';
import 'package:barber_app/features/customer/booking_details/views/booking_details_screen.dart';
import 'package:barber_app/features/customer/booking/views/booking_screen.dart';
import 'package:barber_app/features/customer/booking/views/booking_status_screen.dart';
import 'package:barber_app/features/profile/views/profile_screen.dart';
import 'package:barber_app/features/profile/views/edit_profile_screen.dart';
import 'package:barber_app/features/profile/views/account_settings_screen.dart';
import 'package:barber_app/features/profile/views/change_password_screen.dart';
import 'package:barber_app/features/profile/views/terms_of_conditions_screen.dart';

class AppRoutes {
  static const String splashScreen = "/splash_screen";
  static const String onboardingScreen = "/onboarding_screen";
  static const String selectRoleScreen = "/select_role_screen";
  static const String authScreen = "/auth_screen";
  static const String forgotPasswordScreen = "/forgot_password_screen";
  static const String verifyOtpScreen = "/verify_otp_screen";
  static const String setNewPasswordScreen = "/set_new_password_screen";
  static const String customerNavBar = "/customer_nav_bar";
  static const String salonDetailsScreen = "/salon_details_screen";
  static const String bookingScreen = "/booking_screen";
  static const String bookingStatusScreen = "/booking_status_screen";
  static const String bookingDetailsScreen = "/booking_details_screen";

  static const String profileScreen = "/profile_screen";
  static const String editProfileScreen = "/edit_profile_screen";
  static const String accountSettingsScreen = "/account_settings_screen";
  static const String changePasswordScreen = "/change_password_screen";
  static const String termsOfConditionsScreen = "/terms_of_conditions_screen";

  static List<GetPage> routes = [
    GetPage(name: splashScreen, page: () => const SplashScreen()),
    GetPage(name: onboardingScreen, page: () => const OnboardingScreen()),
    GetPage(name: selectRoleScreen, page: () => const SelectRoleScreen()),
    GetPage(name: authScreen, page: () => const AuthScreen()),
    GetPage(
        name: forgotPasswordScreen, page: () => const ForgotPasswordScreen()),
    GetPage(name: verifyOtpScreen, page: () => const VerifyOtpScreen()),
    GetPage(
        name: setNewPasswordScreen, page: () => const SetNewPasswordScreen()),
    GetPage(name: customerNavBar, page: () => const CustomerNavBar()),
    GetPage(name: salonDetailsScreen, page: () => const SalonDetailsScreen()),
    GetPage(name: bookingScreen, page: () => const BookingScreen()),
    GetPage(name: bookingStatusScreen, page: () => const BookingStatusScreen()),
    GetPage(
        name: bookingDetailsScreen, page: () => const BookingDetailsScreen()),
    GetPage(name: profileScreen, page: () => const ProfileScreen()),
    GetPage(name: editProfileScreen, page: () => const EditProfileScreen()),
    GetPage(
        name: accountSettingsScreen, page: () => const AccountSettingsScreen()),
    GetPage(
        name: changePasswordScreen, page: () => const ChangePasswordScreen()),
    GetPage(
        name: termsOfConditionsScreen,
        page: () => const TermsOfConditionsScreen()),
  ];
}
