import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import 'package:barber_app/data/api/api_client.dart';
import 'package:barber_app/data/api/api_url.dart';
import 'package:barber_app/utils/helper/ToastMsg/toast_message.dart';
import 'package:intl/intl.dart';

class BookingStatusController extends GetxController {
  RxMap<String, dynamic> booking = <String, dynamic>{}.obs;
  RxBool isCancelling = false.obs;
  RxBool isNavigating = false.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      if (Get.arguments is Map<String, dynamic>) {
        booking.value = Get.arguments;
      } else if (Get.arguments is String) {
        fetchBookingDetails(Get.arguments);
      }
    }
  }

  Future<void> fetchBookingDetails(String bookingId) async {
    isLoading.value = true;
    try {
      String url = "${ApiUrl.getSingleBooking}$bookingId";
      var response = await ApiClient.getData(url);
      var jsonResponse = response.body is String ? jsonDecode(response.body) : response.body;

      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        var data = jsonResponse['data'];
        if (data != null) {
          booking.value = data;
        }
      } else {
        showCustomSnackBar(jsonResponse['message'] ?? "Failed to load booking details", isError: true);
      }
    } catch (e) {
      debugPrint("Error fetching booking details: $e");
      showCustomSnackBar("Something went wrong loading booking details", isError: true);
    } finally {
      isLoading.value = false;
    }
  }

  String buildImageUrl(String path) {
    if (path.isEmpty) return "";
    if (path.startsWith('http')) return path;
    String base = ApiUrl.baseUrl.replaceAll("/api/v1/", "").replaceAll("/api/v1", "");
    return "$base$path";
  }

  // Format booking date (e.g. May 17 -> Saturday, May 17)
  String formatBookingDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return "";
    try {
      // Assuming current year since year is not in "May 17"
      int year = DateTime.now().year;
      DateTime dt = DateFormat("MMM dd yyyy").parse("$dateStr $year");
      return DateFormat("EEEE, MMM dd, yyyy").format(dt);
    } catch (e) {
      return dateStr;
    }
  }

  // Format createdAt to (e.g. Sent on Oct 10, 10:30 AM)
  String formatRequestedTime(String? createdAt) {
    if (createdAt == null || createdAt.isEmpty) return "";
    try {
      DateTime dt = DateTime.parse(createdAt).toLocal();
      return "Sent on ${DateFormat("MMM dd, hh:mm a").format(dt)}";
    } catch (e) {
      return "";
    }
  }

  Future<void> cancelRequest() async {
    String bookingId = booking['_id'] ?? "";
    if (bookingId.isEmpty) return;

    isCancelling.value = true;

    try {
      // Prepared status to cancel
      Map<String, String> body = {
        "status": "cancelled",
      };

      // PATCH API call to update status
      var response = await ApiClient.patchData(
        "${ApiUrl.cancelBooking}$bookingId", 
        jsonEncode(body), 
      );

      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse['message'] ?? "Booking cancelled successfully";
        showCustomSnackBar(successMsg, isError: false);
        
        Get.offAllNamed(AppRoutes.customerNavBar);
      } else {
        String errorMsg = jsonResponse['message'] ?? "Cancellation failed";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error in cancelRequest: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isCancelling.value = false;
    }
  }

  void backToHome() {
    Get.offAllNamed(AppRoutes.customerNavBar);
  }
}
