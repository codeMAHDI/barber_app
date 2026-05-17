import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:barber_app/data/api/api_client.dart';
import 'package:barber_app/data/api/api_url.dart';
import 'package:barber_app/features/provider/home/models/provider_booking_model.dart';

class ProviderHomeController extends GetxController {
  RxList<ProviderBookingModel> bookingList = <ProviderBookingModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBookings();
  }

  Future<void> fetchBookings() async {
    isLoading.value = true;
    try {
      // Fetch bookings list for this provider
      // booking/get-my-bookings retrieves both consumer and provider bookings based on role/auth token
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

  String buildImageUrl(String path) {
    if (path.isEmpty) return "";
    if (path.startsWith('http')) return path;
    String base = ApiUrl.baseUrl.replaceAll("/api/v1/", "").replaceAll("/api/v1", "");
    return "$base$path";
  }
}
