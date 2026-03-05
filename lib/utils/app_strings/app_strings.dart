class AppStrings {
  static RegExp passRegexp = RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.{8,}$)');
  static RegExp emailRegexp = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
  static const String fieldCantBeEmpty = "Field can't be empty";
  static const String emailFieldCantBeEmpty = "Please enter your email";
  static const String passwordFieldCantBeEmpty = "Please enter your password";
  static const String checkNetworkConnection = "Check network connection";
  static const String enterThe8Character = "Please Enter The 8 character";
  static const String passwordNotMatch = "Passwords do not match";
  static const String selectYourProfileImage = "Select Your Profile Image";

  //================== Custom Controller String ===================//
  static const String item = "Item";

  ///========================== Onboarding Screen =====================//
  static const String skip = "Skip";
  static const String next = "Next";
  static const String continueTxt = "Continue";
  static const String getStarted = "Get Started";
  static const String alreadyHaveAnAccount = "Already have an account? ";
  static const String hostigo = "Hostigo";
  static const String simplifyYourPropertyManagement =
      "Simplify your property management.";
  static const String welcomeToHostigo = "Welcome to Hostigo";
  static const String welcomeToHostigoSubtitle =
      "List properties, manage bookings, and track services - all in one connected platform.";
  static const String stayInControlWithHostigo = "Stay in control with Hostigo";
  static const String stayInControlWithHostigoSubtitle =
      "Manage your properties, track tasks, and connect with your team wherever you go.";
  static const String selectYourRole = "Select Your Role";
  static const String chooseHowYoulluseHostigo =
      "Choose how you\'ll use 2SEATS";

  static const String serviceProvider = "Service Provider";
  static const String serviceProviderDes =
      "View and complete tasks, and receive direct payments.";
  static const String guest = "Guest";

  ///========================== Auth Screen =====================//
  static const String signIn = "Sign In";
  static const String createAccount = "Create Account";
  static const String emailOrPhone = "Email or Phone";
  static const String enterEmailOrPhone = "Enter email or phone number";
  static const String password = "Password";
  static const String enterPassword = "Enter password";
  static const String forgotPasswordQ = "Forgot Password?";
  static const String byContinuingYouAgree =
      "By continuing, you agree to 2SEATS's ";
  static const String terms = "Terms";
  static const String and = " and ";
  static const String privacyPolicy = "Privacy Policy";
  static const String fullName = "Full Name";
  static const String enterYourName = "Enter your name";
  static const String createStrongPassword = "Create a strong password";
  static const String confirmPassword = "Confirm Password";
  static const String retypePassword = "Retype password";

  ///========================== Forgot Password =====================//
  static const String forgotPassword = "FORGOT PASSWORD";
  static const String forgotPasswordDesc =
      "Enter your registered email or phone number and we'll send you a link to reset your password.";
  static const String requestOtp = "Request OTP";
  static const String backToLogin = "Back to Login";

  ///========================== Verify OTP =====================//
  static const String verifyOtp = "VERIFY OTP";
  static const String verifyOtpDesc =
      "Enter the 6-digit code sent to your email or phone number.";
  static const String resendCodeIn = "Resend code in ";
  static const String verify = "Verify";
  static const String didntReceiveCode = "Didn't receive the code? ";
  static const String resend = "Resend";

  ///========================== Set New Password =====================//
  static const String setNewPassword = "SET A NEW PASSWORD";
  static const String passwordMustHave = "Password must have 6-8 characters.";
  static const String newPassword = "New Password";
  static const String confirmNewPassword = "Confirm New Password";
  static const String updatePassword = "Update Password";

  static const String home = "Home";
  static const String message = "Message";
  static const String profile = "Profile";
  static const String goodEvening = "Good Evening";
  static const String myProperties = "My Properties";
  static const String serciceBookings = "Sercice Bookings";
  static const String guestManagement = "Guest Management";
  static const String myEarning = "My Earning";
  static const String addProfile = "Add Profile";

  ///========================== Salon Details =====================//
  static const String premium = "PREMIUM";
  static const String bookASeat = "BOOK A SEAT";
  static const String about = "ABOUT";
  static const String services = "SERVICES";
  static const String viewAll = "VIEW ALL";
  static const String locationUppercase = "LOCATION";

  ///========================== Booking Screen =====================//
  static const String haircut = "Haircut";
  static const String premiumHaircut = "Premium Haircut";
  static const String today = "Today";
  static const String tomorrow = "Tomorrow";
  static const String phoneNumber = "Phone Number";
  static const String notesOptional = "Notes (Optional)";
  static const String requestBooking = "Request Booking";
  static const String enterFullName = "e.g. John Doe";
  static const String enterPhoneNumber = "+1 (555) 000-0000";
  static const String enterNotes = "Any special requests or details...";

  ///========================== Booking Status Screen =====================//
  static const String bookingStatus = "Booking Status";
  static const String requested = "Requested";
  static const String sentOn = "Sent on Oct 10, 10:30 AM";
  static const String confirmed = "Confirmed";
  static const String waitingForProvider = "Waiting for provider";
  static const String pendingApproval = "PENDING APPROVAL";
  static const String classicMensHaircut = "Classic Men's Haircut";
  static const String theGoldenScissors = "The Golden Scissors Barber Saloon";
  static const String dummyProviderName = "Marcus Thorne";
  static const String dummyProviderRating = "5.0 (482 reviews)";
  static const String thursdayOct24 = "Thursday, Oct 24, 2024";
  static const String timeRange3To345 = "3:00 PM - 3:45 PM";
  static const String dummyAddress2 = "452 Grooming Ave, Suite 102, NY";
  static const String cancelRequest = "Cancel Request";
  static const String providerRespondsWithin =
      "The provider usually responds within 2 hours.";
  static const String whatHappensNext = "What happens next?";

  ///========================== My Bookings Screen =====================//
  static const String myBookings = "My Bookings";
  static const String upcoming = "Upcoming";
  static const String history = "History";
  static const String currentBookings = "CURRENT BOOKINGS";
  static const String sereneSpa = "Serene Spa & Wellness";
  static const String deepTissueMassage = "Deep Tissue Massage";
  static const String elitePerformance = "Elite Performance Lab";
  static const String personalTraining = "Personal Training Session";
  static const String radiantYoga = "Radiant Yoga Studio";
  static const String advancedVinyasa = "Advanced Vinyasa Flow";
  static const String completed = "COMPLETED";
  static const String viewDetails = "View Details >";
  static const String rebook = "Rebook";

  ///========================== Booking Details Screen =====================//
  static const String bookingDetails = "Booking Details";
  static const String confirmedGreen = "CONFIRMED";
  static const String bookingConfirmedDesc =
      "Your booking is confirmed. Please arrive at least 10 minutes early to complete any necessary paperwork.";
  static const String locationTitle = "Location";
  static const String getDirections = "Get Directions";
  static const String dummyMapSalonName = "City Health Medical Center";
  static const String dummyMapAddress = "123 Wellness Way, Suite 400";
  static const String rescheduleBooking = "Reschedule Booking";

  ///========================== Profile Screen =====================//
  static const String myProfile = "My Profile";
  static const String profileInformation = "Profile information";
  static const String editProfile = "Edit Profile";
  static const String accountSettings =
      "Account Settings"; // user typo Account Seetings
  static const String accountSettingsTitle =
      "Account Settings"; // Intentionally correcting typo. If user design has typo, we usually fix it unless asked not to, but the image title says Account Seetings and option says Account Settings. We'll use "Account Settings" for option and title. Let's provide both if needed, but standard is correct spelling.
  static const String accountSettingsTypo = "Account Seetings";
  static const String notification = "Notification";
  static const String logout = "Logout";
  static const String dummyUserName = "John smith";
  static const String dummyUserRole = "Provider";

  ///========================== Edit Profile =====================//
  static const String tapToChangePhoto = "Tap to change photo";
  static const String name = "Name";
  static const String dateOfBirth = "Date of Birth";
  static const String country = "Country";
  static const String save = "Save";

  ///========================== Account Settings =====================//
  static const String changePassword = "Change Password";
  static const String termsOfServices = "Terms of services";
  static const String aboutUs = "About us";
  static const String deleteAccount = "Delete Account";

  ///========================== Change Password =====================//
  static const String currentPassword = "Current Password";
  static const String newPasswordProfile =
      "New Password"; // Already have newPassword but just in case
  static const String confirmPasswordProfile = "Confirm Password";

  ///========================== Terms =====================//
  static const String termsOfConditions = "Terms of Conditions";
  static const String dummyTerms =
      "Lorem ipsum dolor sit amet consectetur. Imperdiet iaculis convallis bibendum massa id elementum consectetur neque mauris.";

  ///========================== Provider Build Profile =====================//
  static const String buildYourProfile = "Build your profile";
  static const String buildProfileDesc =
      "Let's set up your digital storefront. This is how clients will see you on 2Seats.";
  static const String uploadLogo = "UPLOAD LOGO";
  static const String shopBusinessName = "SHOP / BUSINESS NAME";
  static const String shopBusinessHint = "e.g. Red Diamond Parlor";
  static const String category = "CATEGORY";
  static const String city = "CITY";
  static const String searchYourCity = "Search your city";
  static const String shortAboutDescription = "SHORT ABOUT DESCRIPTION";
  static const String aboutDescHint =
      "Tell your clients what makes your service unique...";
  static const String completeSetup = "Complete Setup";
  static const String youCanChangeTheseDetails =
      "YOU CAN CHANGE THESE DETAILS LATER IN SETTINGS";

  ///========================== Provider Home Screen =====================//
  static const String goodMorning = "Good Morning,";
  static const String providerUserName = "Alex";
  static const String readyForYourBusyDay = "Ready for your busy day?";
  static const String membershipLabel = "Membership";
  static const String bronze = "Bronze";
  static const String pendingRequests = "Pending Requests";
  static const String rating = "Rating";
  static const String upcomingBookings = "Upcoming Bookings";

  // Dummy booking data
  static const String sarahJenkins = "Sarah Jenkins";
  static const String classicLashSet = "Classic Lash Set";
  static const String michaelRivera = "Michael Rivera";
  static const String fullBeardGrooming = "Full Beard Grooming";
  static const String emilyDavis = "Emily Davis";
  static const String hybridLashFill = "Hybrid Lash Fill";
  static const String pending = "PENDING";
}
