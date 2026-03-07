import 'package:get/get.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';

class ProviderBookingsController extends GetxController {
  final RxInt selectedTabIndex = 0.obs;

  final List<String> tabs = [
    AppStrings.requests,
    AppStrings.availability,
    AppStrings.upcomingBookingsTab,
    AppStrings.membership,
  ];

  String get screenTitle {
    switch (selectedTabIndex.value) {
      case 0:
        return AppStrings.pendingRequest;
      case 1:
        return AppStrings.providerAvailability;
      case 2:
        return AppStrings.upcomingBookingsTab;
      case 3:
        return AppStrings.membership;
      default:
        return AppStrings.myBookings;
    }
  }

  void onTabChanged(int index) {
    selectedTabIndex.value = index;
  }

  // --- Availability Tab Logics ---
  final RxBool isAvailableToday = true.obs;

  void toggleAvailability(bool value) {
    isAvailableToday.value = value;
  }

  void onDeleteTimeSlot(int id) {
    Get.snackbar("Deleted", "Time slot removed");
  }

  void onAddNewTimeSlot() {
    Get.snackbar("Add", "Adding new time slot...");
  }

  // --- Requests Tab Logics ---
  void onAcceptRequest(String id) {
    Get.snackbar("Accepted", "Request accepted!");
  }

  void onDeclineRequest(String id) {
    Get.snackbar("Declined", "Request declined!");
  }

  // --- Upcoming Tab Logics ---
  final RxInt subTabIndex = 0.obs;

  void onSubTabChanged(int index) {
    subTabIndex.value = index;
  }

  void onViewAppointmentDetails(String id) {
    Get.snackbar("Details", "Viewing appointment details...");
  }
}
