import 'dart:convert';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import 'package:barber_app/data/api/api_client.dart';
import 'package:barber_app/data/api/api_url.dart';

import 'package:barber_app/features/customer/home/models/service_model.dart';

class SalonDetailsController extends GetxController {
  Rxn<ServiceModel> serviceData = Rxn<ServiceModel>();
  RxBool isLoading = false.obs;
  
  // Track selected service ID
  RxString selectedServiceId = "".obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is Map) {
      String? serviceId = (Get.arguments as Map)['serviceId'];
      if (serviceId != null) {
        fetchServiceDetails(serviceId);
      }
    }
  }

  void selectService(String id) {
    selectedServiceId.value = id;
  }


  Future<void> fetchServiceDetails(String serviceId) async {
    isLoading.value = true;
    try {
      String url = "${ApiUrl.getSingleService}$serviceId";
      var response = await ApiClient.getData(url);

      var jsonResponse =
          response.body is String ? jsonDecode(response.body) : response.body;

      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        var data = jsonResponse['data'];
        if (data != null) {
          serviceData.value = ServiceModel.fromJson(data);
        }
      }
    } catch (e) {
      debugPrint("Error fetching service details: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// Helper to build full image URL
  String buildImageUrl(String path) {
    if (path.startsWith('http')) return path;
    String base = ApiUrl.baseUrl.replaceAll("/api/v1/", "").replaceAll("/api/v1", "");
    return "$base$path";
  }

  void bookSeat() {
    if (selectedServiceId.value.isEmpty) {
      Get.snackbar(
        "Selection Required",
        "Please select a service before booking",
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.red,
        colorText: Colors.white,
      );
      return;
    }

    Get.toNamed(AppRoutes.bookingScreen, arguments: {
      'service': serviceData.value,
    });
  }
}
