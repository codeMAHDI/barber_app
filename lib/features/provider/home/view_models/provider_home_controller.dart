import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:barber_app/data/api/api_client.dart';
import 'package:barber_app/data/api/api_url.dart';
import 'package:barber_app/features/provider/home/models/provider_booking_model.dart';
import 'package:barber_app/features/provider/home/models/provider_pending_bookings_model.dart';
import 'package:barber_app/features/provider/home/models/provider_business_model.dart';

class ProviderHomeController extends GetxController {
  RxList<ProviderBookingModel> bookingList = <ProviderBookingModel>[].obs;
  RxBool isLoading = false.obs;

  // Real-time stats properties
  RxInt pendingRequestsCount = 0.obs;
  RxDouble avgRating = 0.0.obs;
  RxInt totalReviews = 0.obs;
  RxString membershipStatus = "Bronze".obs; // Default membership plan

  @override
  void onInit() {
    super.onInit();
    fetchBookings();
    fetchPendingRequests();
    fetchBusinessDetails();
    fetchMembershipStatus();
  }

  Future<void> fetchBookings() async {
    isLoading.value = true;
    try {
      String url = "${ApiUrl.getProviderBookings}?page=1&limit=20";
      var response = await ApiClient.getData(url);
      var jsonResponse = response.body is String ? jsonDecode(response.body) : response.body;

      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        List data = jsonResponse['data'];
        List<ProviderBookingModel> items = data.map((e) => ProviderBookingModel.fromJson(e)).toList();
        bookingList.assignAll(items);
      }
    } catch (e) {
      debugPrint("Error fetching provider bookings: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchPendingRequests() async {
    try {
      String url = ApiUrl.getProviderPendingBookings;
      var response = await ApiClient.getData(url);
      var jsonResponse = response.body is String ? jsonDecode(response.body) : response.body;

      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        var model = ProviderPendingBookingsModel.fromJson(jsonResponse);
        pendingRequestsCount.value = model.meta?.totalBookings ?? model.data?.length ?? 0;
      }
    } catch (e) {
      debugPrint("Error fetching pending requests count: $e");
    }
  }

  Future<void> fetchBusinessDetails() async {
    try {
      String url = ApiUrl.getProviderBusiness;
      var response = await ApiClient.getData(url);
      var jsonResponse = response.body is String ? jsonDecode(response.body) : response.body;

      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        var model = ProviderBusinessModel.fromJson(jsonResponse);
        if (model.data != null) {
          avgRating.value = model.data!.avgRating ?? 0.0;
          totalReviews.value = model.data!.totalReviews ?? 0;
        }
      }
    } catch (e) {
      debugPrint("Error fetching provider business details: $e");
    }
  }

  Future<void> fetchMembershipStatus() async {
    try {
      var response = await ApiClient.getData(ApiUrl.myProfile);
      var jsonResponse = response.body is String ? jsonDecode(response.body) : response.body;

      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        var data = jsonResponse['data'];
        if (data != null) {
          bool isFounded = data['isFoundedMember'] ?? false;
          if (isFounded) {
            membershipStatus.value = "Founding Member";
          } else if (data['subscriptionId'] != null) {
            membershipStatus.value = data['subscriptionId']['planName'] ?? "Bronze";
          } else {
            membershipStatus.value = "Bronze";
          }
        }
      }
    } catch (e) {
      debugPrint("Error fetching membership status: $e");
    }
  }

  String buildImageUrl(String path) {
    if (path.isEmpty) return "";
    if (path.startsWith('http')) return path;
    String base = ApiUrl.baseUrl.replaceAll("/api/v1/", "").replaceAll("/api/v1", "");
    return "$base$path";
  }
}
