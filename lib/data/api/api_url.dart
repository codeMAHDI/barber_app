class ApiUrl {
  static String socketUrl({required String id}) => "http://3.23.1.245:5002?userId=$id";

  // static const String baseUrl = "https://receiver-hire-announcement-lodge.trycloudflare.com/api/v1/";
  static const String baseUrl = "https://twoseats-backend.onrender.com/api/v1/";
  // static const String baseUrl = "https://worm-lang-parents-stewart.trycloudflare.com/api/v1/";
  static const String imageUrl = "http://10.10.20.42:8001";



  ///========================= Authentication =========================
  static const String login = "auth/login";
  static const String createUser = "auth/create-user";
  static const String verifyRegistration = "auth/verify-registration";
  static const String resendOtp = "auth/resend-otp";
  static const String forgotPassword = "auth/forgot-password";
  static const String verifyResetOtp = "auth/verify-reset-otp";
  static const String resetPassword = "auth/reset-password";
  static const String refreshToken = "auth/refresh-token";
  static const String logout = "auth/logout";
  static const String changePassword = "auth/change-password";
  static const String deleteAccount = "auth/delete-my-account";



  ///========================= Profile Screen=========================
  static const String myProfile = "auth/my-profile";
  static const String updateProfile = "user/update-profile";



  ///========================= Legal Documents =========================
  static const String termsAndCondition = "legalDoc/get-doc/termsAndCondition";
  static const String privacyPolicy = "legalDoc/get-doc/privacyPolicy";
  static const String aboutUs = "legalDoc/get-doc/aboutUs";



  ///========================= Provider Profile Setup =========================
  static const String createBusiness = "business/create-business";
  static const String getMyBusiness = "business/get-my-business";



  ///========================= Customer =========================
  static const String getAllServices = "service/get-all-services";
  static const String getSingleService = "service/get-single-service/";
  static const String createBooking = "booking/create-booking";
  static const String getMyBookings = "booking/get-my-bookings";
  static const String getSingleBooking = "booking/get-single-booking/";
  static const String cancelBooking = "booking/update-status/";



  ///=========================  Provider =========================
  static const String getAllSubscriptions = "subscription/get-all-subscriptions";
  static const String selectPlan = "subscription/select-plan/";
  static const String createService = "service/create-service";
  static const String getProviderBookings = "booking/get-my-bookings";
  static const String getProviderPendingBookings = "business/get-my-pending-bookings";
  static const String getProviderBusiness = "business/get-my-business";
  static const String getProviderServices = "service/get-my-services";
  static const String getPendingRequestList = "business/get-my-pending-bookings";
  static const String updateBookingStatus = "booking/update-status/";






}