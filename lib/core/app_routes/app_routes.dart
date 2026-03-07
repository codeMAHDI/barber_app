import 'package:get/get.dart';

/// ======================== COMMON (Both Roles) ========================
import 'package:barber_app/features/splash/splash_screen.dart';
import 'package:barber_app/features/onboarding/views/onboarding_screen.dart';
import 'package:barber_app/features/onboarding/views/select_role_screen.dart';
import 'package:barber_app/features/auth/views/auth_screen/auth_screen.dart';
import 'package:barber_app/features/auth/views/forgot_password/forgot_password_screen.dart';
import 'package:barber_app/features/auth/views/verify_otp/verify_otp_screen.dart';
import 'package:barber_app/features/auth/views/set_new_password/set_new_password_screen.dart';

/// ======================== CUSTOMER ROLE ========================
import 'package:barber_app/global_widgets/custom_nav_bar/customer_nav_bar.dart';
import 'package:barber_app/features/customer/salon_details/views/salon_details_screen.dart';
import 'package:barber_app/features/customer/booking/views/booking_screen.dart';
import 'package:barber_app/features/customer/booking/views/booking_status_screen.dart';
import 'package:barber_app/features/customer/booking_details/views/booking_details_screen.dart';

/// ======================== PROVIDER ROLE ========================
import 'package:barber_app/features/provider/build_profile/views/build_profile_screen.dart';
import 'package:barber_app/global_widgets/custom_nav_bar/provider_nav_bar.dart';
import 'package:barber_app/features/provider/membership/views/membership_screen.dart';
import 'package:barber_app/features/provider/add_service/views/add_service_screen.dart';
import 'package:barber_app/features/provider/add_service/views/seat_capacity_screen.dart';
import 'package:barber_app/features/provider/add_service/views/seat_availability_screen.dart';
import 'package:barber_app/features/provider/add_service/views/service_success_screen.dart';

/// ======================== SHARED (Profile - Both Roles) ========================
import 'package:barber_app/features/profile/views/profile_screen.dart';
import 'package:barber_app/features/profile/views/edit_profile_screen.dart';
import 'package:barber_app/features/profile/views/account_settings_screen.dart';
import 'package:barber_app/features/profile/views/change_password_screen.dart';
import 'package:barber_app/features/profile/views/terms_of_conditions_screen.dart';
import 'package:barber_app/features/profile/views/about_us_screen.dart';
import 'package:barber_app/features/profile/views/privacy_policy_screen.dart';

class AppRoutes {
  /// ==================== COMMON ROUTES (Both Roles) ====================
  static const String splashScreen = "/splash_screen";
  static const String onboardingScreen = "/onboarding_screen";
  static const String selectRoleScreen = "/select_role_screen";
  static const String authScreen = "/auth_screen";
  static const String forgotPasswordScreen = "/forgot_password_screen";
  static const String verifyOtpScreen = "/verify_otp_screen";
  static const String setNewPasswordScreen = "/set_new_password_screen";

  /// ==================== CUSTOMER ROLE ROUTES ====================
  static const String customerNavBar = "/customer_nav_bar";
  static const String salonDetailsScreen = "/salon_details_screen";
  static const String bookingScreen = "/booking_screen";
  static const String bookingStatusScreen = "/booking_status_screen";
  static const String bookingDetailsScreen = "/booking_details_screen";

  /// ==================== PROVIDER ROLE ROUTES ====================
  static const String buildProfileScreen = "/build_profile_screen";
  static const String providerNavBar = "/provider_nav_bar";
  static const String membershipScreen = "/membership_screen";
  static const String addServiceScreen = "/add_service_screen";
  static const String seatCapacityScreen = "/seat_capacity_screen";
  static const String seatAvailabilityScreen = "/seat_availability_screen";
  static const String serviceSuccessScreen = "/service_success_screen";

  /// ==================== SHARED ROUTES (Profile - Both Roles) ====================
  static const String profileScreen = "/profile_screen";
  static const String editProfileScreen = "/edit_profile_screen";
  static const String accountSettingsScreen = "/account_settings_screen";
  static const String changePasswordScreen = "/change_password_screen";
  static const String termsOfConditionsScreen = "/terms_of_conditions_screen";
  static const String aboutUsScreen = "/about_us_screen";
  static const String privacyPolicyScreen = "/privacy_policy_screen";

  static List<GetPage> routes = [
    /// ==================== COMMON PAGES ====================
    GetPage(name: splashScreen, page: () => const SplashScreen()),
    GetPage(name: onboardingScreen, page: () => const OnboardingScreen()),
    GetPage(name: selectRoleScreen, page: () => const SelectRoleScreen()),
    GetPage(name: authScreen, page: () => const AuthScreen()),
    GetPage(
        name: forgotPasswordScreen, page: () => const ForgotPasswordScreen()),
    GetPage(name: verifyOtpScreen, page: () => const VerifyOtpScreen()),
    GetPage(
        name: setNewPasswordScreen, page: () => const SetNewPasswordScreen()),

    /// ==================== CUSTOMER PAGES ====================
    GetPage(name: customerNavBar, page: () => const CustomerNavBar()),
    GetPage(name: salonDetailsScreen, page: () => const SalonDetailsScreen()),
    GetPage(name: bookingScreen, page: () => const BookingScreen()),
    GetPage(name: bookingStatusScreen, page: () => const BookingStatusScreen()),
    GetPage(
        name: bookingDetailsScreen, page: () => const BookingDetailsScreen()),

    /// ==================== PROVIDER PAGES ====================
    GetPage(name: buildProfileScreen, page: () => const BuildProfileScreen()),
    GetPage(name: providerNavBar, page: () => const ProviderNavBar()),
    GetPage(name: membershipScreen, page: () => const MembershipScreen()),
    GetPage(name: addServiceScreen, page: () => const AddServiceScreen()),
    GetPage(name: seatCapacityScreen, page: () => const SeatCapacityScreen()),
    GetPage(
        name: seatAvailabilityScreen,
        page: () => const SeatAvailabilityScreen()),
    GetPage(
        name: serviceSuccessScreen, page: () => const ServiceSuccessScreen()),

    /// ==================== SHARED PAGES (Profile - Both Roles) ====================
    GetPage(name: profileScreen, page: () => const ProfileScreen()),
    GetPage(name: editProfileScreen, page: () => const EditProfileScreen()),
    GetPage(
        name: accountSettingsScreen, page: () => const AccountSettingsScreen()),
    GetPage(
        name: changePasswordScreen, page: () => const ChangePasswordScreen()),
    GetPage(
        name: termsOfConditionsScreen,
        page: () => const TermsOfConditionsScreen()),
    GetPage(name: aboutUsScreen, page: () => const AboutUsScreen()),
    GetPage(name: privacyPolicyScreen, page: () => const PrivacyPolicyScreen()),
  ];
}
