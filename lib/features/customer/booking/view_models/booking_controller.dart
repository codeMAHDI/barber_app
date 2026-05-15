import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:barber_app/data/api/api_client.dart';
import 'package:barber_app/features/customer/home/models/service_model.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';

import '../../../../data/api/api_url.dart';

class BookingController extends GetxController {
  late ServiceModel service;
  
  final fullNameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final notesController = TextEditingController();

  RxInt seatCount = 1.obs;

  Rx<DateTime?> selectedDate = Rx<DateTime?>(null);
  Rx<TimeOfDay?> selectedFromTime = Rx<TimeOfDay?>(null);
  Rx<TimeOfDay?> selectedToTime = Rx<TimeOfDay?>(null);
  
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments['service'] != null) {
      service = Get.arguments['service'];
    }
  }

  void incrementSeat() {
    seatCount.value++;
  }

  void decrementSeat() {
    if (seatCount.value > 1) {
      seatCount.value--;
    }
  }


  void selectDate(DateTime date) {
    selectedDate.value = date;
  }

  Future<void> selectFromTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedFromTime.value ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: const Color(0xffD90000), // App primary color
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      selectedFromTime.value = picked;
    }
  }

  Future<void> selectToTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedToTime.value ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: const Color(0xffD90000), // App primary color
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      selectedToTime.value = picked;
    }
  }

  String formatTimeOfDay(TimeOfDay? time) {
    if (time == null) return "";
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    final format = DateFormat.jm(); // 12:00 PM format
    return format.format(dt);
  }

  Future<void> requestBooking() async {
    if (selectedDate.value == null || selectedFromTime.value == null || selectedToTime.value == null) {
      Get.snackbar("Error", "Please select date and time slots");
      return;
    }
    
    if (fullNameController.text.isEmpty || phoneNumberController.text.isEmpty) {
      Get.snackbar("Error", "Please fill in all required fields");
      return;
    }

    isLoading.value = true;
    
    try {
      final String formattedDate = DateFormat("MMM dd").format(selectedDate.value!); // e.g. Oct 24
      
      final Map<String, dynamic> body = {
        "bookings": [
          {
            "serviceId": service.id,
            "bookingDate": formattedDate,
            "from": formatTimeOfDay(selectedFromTime.value),
            "to": formatTimeOfDay(selectedToTime.value),
            "fullName": fullNameController.text,
            "phoneNumber": phoneNumberController.text,
            "notes": notesController.text,
            "seatNumber": seatCount.value.toString()
          }
        ]
      };

      final response = await ApiClient.postData(ApiUrl.createBooking, body);
      
      final jsonResponse = response.body is String ? jsonDecode(response.body) : response.body;

      if (response.statusCode == 201 || (response.statusCode == 200 && jsonResponse['success'] == true)) {
        Get.snackbar("Success", "Booking created successfully");
        Get.toNamed(AppRoutes.bookingStatusScreen);
      } else {
        Get.snackbar("Error", jsonResponse['message'] ?? "Failed to create booking",);
      }
    } catch (e) {
      Get.snackbar("Error", "An unexpected error occurred");
    } finally {
      isLoading.value = false;
    }
  }
}
