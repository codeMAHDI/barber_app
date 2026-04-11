class ApiUrl {
  static String socketUrl({required String id}) => "http://3.23.1.245:5002?userId=$id";

  // static const String baseUrl = "https://receiver-hire-announcement-lodge.trycloudflare.com/api/v1";
  static const String baseUrl = "http://10.10.20.42:8001/api/v1/";
  static const String imageUrl = "http://3.23.1.245:5002/v1/";



  ///========================= Authentication =========================
  static const String login = "auth/login";
  static const String createUser = "auth/create-user";
  static const String verifyRegistration = "auth/verify-registration";
  static const String resendOtp = "auth/resend-otp";
  static const String forgotPassword = "auth/forgot-password";
  static const String verifyResetOtp = "auth/verify-reset-otp";
  static const String resetPassword = "auth/reset-password";
  static const String refreshToken = "auth/refresh-token";


  ///========================= Profile Screen=========================




  ///========================= Customer =========================




  ///=========================  Provider =========================





}