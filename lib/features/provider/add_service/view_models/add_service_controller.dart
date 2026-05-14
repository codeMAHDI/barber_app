import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import 'package:barber_app/data/api/api_client.dart';
import 'package:barber_app/data/api/api_url.dart';
import 'package:barber_app/utils/helper/ToastMsg/toast_message.dart';

import '../models/availability_model.dart';
import '../models/business_model.dart';

class AddServiceController extends GetxController {
  // --- Screen 1: Add Service ---
  final TextEditingController serviceNameController = TextEditingController();
  final TextEditingController serviceTypeController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController durationController = TextEditingController();

  Rxn<BusinessModel> selectedBusiness = Rxn<BusinessModel>();
  RxBool isLoadingBusiness = false.obs;

  RxList<File> serviceImages = <File>[].obs;
  final ImagePicker _picker = ImagePicker();

  // --- Screen 2/3: Seat Availability ---
  // Default availability empty so user sees the empty state
  RxList<AvailabilityModel> availabilityList = <AvailabilityModel>[].obs;

  RxBool isSubmitting = false.obs;

  @override
  void onInit() {
    super.onInit();
    _fetchMyBusiness();
  }

  Future<void> _fetchMyBusiness() async {
    isLoadingBusiness.value = true;
    try {
      var response = await ApiClient.getData(ApiUrl.getMyBusiness);
      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        var data = jsonResponse['data'];
        if (data != null) {
          selectedBusiness.value = BusinessModel.fromJson(data);
          debugPrint("=====> Selected Business ID: ${selectedBusiness.value?.id} <=====");
        }
      }
    } catch (e) {
      debugPrint("Error fetching business: $e");
    } finally {
      isLoadingBusiness.value = false;
    }
  }

  Future<void> pickImages() async {
    final List<XFile> images = await _picker.pickMultiImage();
    if (images.isNotEmpty) {
      serviceImages.addAll(images.map((e) => File(e.path)));
    }
  }

  void removeImage(int index) {
    serviceImages.removeAt(index);
  }

  // --- Availability Management ---
  void addDateSlot(String date) {
    if (!availabilityList.any((element) => element.date == date)) {
      availabilityList.add(AvailabilityModel(date: date, availableSeats: "1", slots: []));
    }
  }

  void removeDateSlot(String date) {
    availabilityList.removeWhere((element) => element.date == date);
  }

  void increaseDateCapacity(String date) {
    var item = availabilityList.firstWhereOrNull((element) => element.date == date);
    if (item != null) {
      int current = int.tryParse(item.availableSeats) ?? 1;
      item.availableSeats = (current + 1).toString();
      availabilityList.refresh();
    }
  }

  void decreaseDateCapacity(String date) {
    var item = availabilityList.firstWhereOrNull((element) => element.date == date);
    if (item != null) {
      int current = int.tryParse(item.availableSeats) ?? 1;
      if (current > 1) {
        item.availableSeats = (current - 1).toString();
        availabilityList.refresh();
      }
    }
  }

  void addTimeSlot(String date, String from, String to) {
    var item = availabilityList.firstWhereOrNull((element) => element.date == date);
    if (item != null) {
      // Basic check to avoid exact duplicates
      if (!item.slots.any((s) => s.from == from && s.to == to)) {
        item.slots.add(TimeSlotModel(from: from, to: to));
        availabilityList.refresh(); 
      }
    }
  }

  void removeTimeSlot(String date, TimeSlotModel slot) {
    var item = availabilityList.firstWhereOrNull((element) => element.date == date);
    if (item != null) {
      item.slots.removeWhere((s) => s.from == slot.from && s.to == slot.to);
      availabilityList.refresh();
    }
  }

  // --- Navigation & Submission ---

  void onSaveAndContinue() {
    if (selectedBusiness.value?.id == null) {
      showCustomSnackBar("Business info not loaded yet.", isError: true);
      return;
    }
    if (serviceNameController.text.trim().isEmpty || 
        serviceTypeController.text.trim().isEmpty || 
        priceController.text.trim().isEmpty || 
        durationController.text.trim().isEmpty) {
      showCustomSnackBar("Please fill all fields", isError: true);
      return;
    }
    if (serviceImages.isEmpty) {
      showCustomSnackBar("Please select at least one image", isError: true);
      return;
    }

    // Skip SeatCapacityScreen and go directly to SeatAvailabilityScreen
    Get.toNamed(AppRoutes.seatAvailabilityScreen);
  }

  Future<void> onSaveAvailability() async {
    isSubmitting.value = true;
    try {
      String availabilityJson = jsonEncode(availabilityList.map((e) => e.toJson()).toList());

      Map<String, String> body = {
        "selectBusiness": selectedBusiness.value!.id ?? "",
        "serviceName": serviceNameController.text.trim(),
        "serviceType": serviceTypeController.text.trim(),
        "servicePrice": priceController.text.trim(),
        "serviceDuration": durationController.text.trim(),
        "availability": availabilityJson,
      };

      List<MultipartBody> multiPartList = [];
      for (int i = 0; i < serviceImages.length; i++) {
        multiPartList.add(MultipartBody("serviceImages", serviceImages[i]));
      }

      var response = await ApiClient.postMultipartData(
        ApiUrl.createService, 
        body, 
        multipartBody: multiPartList
      );

      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      if (response.statusCode == 200 || response.statusCode == 201) {
        String successMsg = jsonResponse['message'] ?? "Service created successfully";
        showCustomSnackBar(successMsg, isError: false);
        
        Get.toNamed(AppRoutes.serviceSuccessScreen);
      } else {
        String errorMsg = jsonResponse['message'] ?? "Failed to create service";
        showCustomSnackBar(errorMsg, isError: true);
      }

    } catch (e) {
      debugPrint("Error in onSaveAvailability: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      isSubmitting.value = false;
    }
  }

  void onBackToDashboard() {
    Get.offAllNamed(AppRoutes.providerNavBar);
  }

  void onViewServiceList() {
    Get.back();
    Get.back();
    Get.back();
    Get.back();
  }
}
