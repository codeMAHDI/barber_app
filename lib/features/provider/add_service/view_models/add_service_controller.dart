import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';

class AddServiceController extends GetxController {
  final TextEditingController serviceNameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController durationController = TextEditingController();

  final RxInt capacity = 4.obs;

  void increaseCapacity() {
    capacity.value++;
  }

  void decreaseCapacity() {
    if (capacity.value > 1) {
      capacity.value--;
    }
  }

  void onSaveAndContinue() {
    // Navigate to Seat Capacity Screen
    Get.toNamed(AppRoutes.seatCapacityScreen);
  }

  void onConfirmCapacity() {
    // Navigate to Seat Availability Screen
    Get.toNamed(AppRoutes.seatAvailabilityScreen);
  }

  void onSaveAvailability() {
    // Navigate to Success Screen
    Get.toNamed(AppRoutes.serviceSuccessScreen);
  }

  void onBackToDashboard() {
    // Navigate back to Provider Home Screen
    Get.offAllNamed(AppRoutes.providerNavBar);
  }

  void onViewServiceList() {
    // Navigate back to the Services List Screen
    Get.back();
    Get.back();
    Get.back();
    Get.back();
  }
}
