import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:barber_app/data/api/api_client.dart';
import 'package:barber_app/data/api/api_url.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/helper/ToastMsg/toast_message.dart';
import '../models/provider_pending_request_model.dart';

class ProviderBookingsController extends GetxController {
  final RxInt selectedTabIndex = 0.obs;

  final List<String> tabs = [
    AppStrings.requests,
    AppStrings.availability,
    AppStrings.upcomingBookingsTab,
  ];

  // Requests API integration properties
  RxList<ProviderPendingRequestModel> pendingRequestsList = <ProviderPendingRequestModel>[].obs;
  RxBool isLoadingRequests = false.obs;

  String get screenTitle {
    switch (selectedTabIndex.value) {
      case 0:
        return AppStrings.pendingRequest;
      case 1:
        return AppStrings.providerAvailability;
      case 2:
        return AppStrings.upcomingBookingsTab;
      default:
        return AppStrings.myBookings;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchPendingRequestsList();
  }

  void onTabChanged(int index) {
    selectedTabIndex.value = index;
    if (index == 0) {
      fetchPendingRequestsList();
    }
  }

  // --- Requests Tab API Call ---
  Future<void> fetchPendingRequestsList() async {
    isLoadingRequests.value = true;
    try {
      var response = await ApiClient.getData(ApiUrl.getPendingRequestList);
      var jsonResponse = response.body is String ? jsonDecode(response.body) : response.body;

      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        List data = jsonResponse['data'];
        List<ProviderPendingRequestModel> items = data.map((e) => ProviderPendingRequestModel.fromJson(e)).toList();
        pendingRequestsList.assignAll(items);
      }
    } catch (e) {
      debugPrint("Error fetching pending requests list: $e");
    } finally {
      isLoadingRequests.value = false;
    }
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
  Future<void> updateRequestStatus(String bookingId, String newStatus) async {
    if (bookingId.isEmpty) return;

    isLoadingRequests.value = true;
    try {
      Map<String, String> body = {
        "status": newStatus,
      };

      var response = await ApiClient.patchData(
        "${ApiUrl.updateBookingStatus}$bookingId",
        jsonEncode(body),
      );

      var jsonResponse = response.body is String ? jsonDecode(response.body) : response.body;

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse['message'] ?? "Request $newStatus successfully";
        showCustomSnackBar(successMsg, isError: false);
        // Refresh the pending requests list dynamically
        await fetchPendingRequestsList();
      } else {
        String errorMsg = jsonResponse['message'] ?? "Failed to update request status";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error updating request status: $e");
      showCustomSnackBar("Something went wrong updating request status", isError: true);
    } finally {
      isLoadingRequests.value = false;
    }
  }

  void onAcceptRequest(String id) {
    updateRequestStatus(id, "confirmed");
  }

  void onDeclineRequest(String id) {
    updateRequestStatus(id, "cancelled");
  }

  // --- Upcoming Tab Logics ---
  final RxInt subTabIndex = 0.obs;

  void onSubTabChanged(int index) {
    subTabIndex.value = index;
  }

  void onViewAppointmentDetails(String id) {
    Get.snackbar("Details", "Viewing appointment details...");
  }

  String buildImageUrl(String path) {
    if (path.isEmpty) return "";
    if (path.startsWith('http')) return path;
    String base = ApiUrl.baseUrl.replaceAll("/api/v1/", "").replaceAll("/api/v1", "");
    return "$base$path";
  }
}
