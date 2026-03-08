# Barber & Salon Booking App

Welcome to the **Barber & Salon Booking App**! This is a comprehensive, multi-role Flutter application built to seamlessly connect Customers with Service Providers (Barbers/Salons). It offers a complete workflow from discovering services and booking appointments, to managing provider schedules and tracking business analytics.

## 📱 App Scope & Key Features

This application caters to two primary distinct user roles: **Customer** and **Service Provider**.

### 1. Common Features
- **Authentication & Onboarding**: Clean onboarding flow, role selection (Customer/Provider), Secure Login, Registration, and OTP-based password recovery.
- **Profile Management**: Detailed profile creation, Edit Profile, Account Settings, Change Password, and legal pages (Privacy Policy, Terms of Conditions, About Us).
- **Real-time Capabilities**: Support for real-time app interactions and dynamic refreshes.

### 2. Customer Features
- **Discovery & Exploration**: Browse local barber shops and salons intuitively via the Home Dashboard.
- **Salon/Service Details**: View in-depth details of a salon, including their catalog of services, reviews, and gallery.
- **Appointment Booking**: Select specific services, choose time slots based on the provider's availability, and book appointments.
- **My Bookings Tracker**: 
  - Track **Upcoming Bookings** and active requests.
  - Review **Booking History** and past appointments.
  - View real-time **Booking Statuses** (Pending, Confirmed, Completed, Cancelled).

### 3. Service Provider Features
- **Provider Dashboard**: A comprehensive home screen displaying daily metrics, pending requests, average ratings, and quick access to upcoming bookings.
- **Service Management**:
  - Add new services with specific pricing, duration, and cover images.
  - Define **Seat Capacity** to handle multiple parallel bookings or concurrent customers.
  - Advanced **Seat Availability** to manage available days, set specific 9-to-5 slots, copy slots across days, and visually block off time.
- **Bookings Management**:
  - **Pending Requests**: Review incoming customer booking requests to easily Accept or Decline.
  - **Upcoming Schedule**: View a timeline of confirmed bookings organized by "Today", "This Week", and "All".
- **Membership**: Manage provider tiered memberships (e.g., Bronze, Gold) to unlock premium platform reach or features.

---

## 🛠 Tech Stack & Architecture

- **Framework**: Flutter (Dart)
- **State Management, Navigation & Routing**: [GetX](https://pub.dev/packages/get) (`^4.6.6`)
- **Responsive UI**: `flutter_screenutil` (Ensuring pixel-perfect design across all device screens).
- **Networking APIs**: `http` for REST interactions, `socket_io_client` for real-time web socket events.
- **Typography & Assets**: `google_fonts` (Inter font family), `flutter_svg`, `cached_network_image`.
- **UI Components**: `table_calendar`, `pin_code_fields`, `carousel_slider`, `dotted_border`.
- **Local Storage**: `shared_preferences`

---

## 📂 Project Structure

The project follows a modular, feature-based architecture utilizing MVC/MVVM patterns with GetX. 

```
lib/
│
├── core/
│   ├── theme/           # Global themes, AppColors, Fonts
│   └── app_routes/      # GetX Route definitions and navigation paths
│
├── features/            # Feature-driven modules
│   ├── auth/            # Login, Signup, OTP, Forgot Password
│   ├── customer/        # Customer-specific screens (Home, Bookings, Salon Details)
│   ├── provider/        # Provider-specific screens (Dashboard, Manage Services, Availability)
│   ├── profile/         # Shared profile and settings screens
│   ├── onboarding/      # Splash and initial onboarding screens
│   └── splash/          # App initialization
│
├── global_widgets/      # Highly reusable, decoupled UI components (Custom Buttons, AppBars, NavBars)
│
├── utils/
│   ├── app_images.dart    # Asset image constants
│   ├── app_strings.dart   # String constants for localization
│   └── helper/            # Utilities (Device Config, Toast messages)
│
└── main.dart            # Application Entry Point
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `^3.6.0` or higher
- Dart SDK installed
- Android Studio / Xcode configured for emulators

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

## 🎨 UI & Theming Strategy
- The app utilizes a consistent global theme configured in `lib/core/theme/app_colors.dart`.
- The global background color is established as a soft off-white (`#F8F5F5` / `AppColors.background`) to make widgets and red accent colors pop.
- Custom reusable widgets (`CustomButton`, `CustomTextField`, `CustomTabBar`) are leveraged across the entire application to ensure UI parity and fast scaling.
