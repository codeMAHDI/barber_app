import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:barber_app/data/api/api_client.dart';
import 'package:barber_app/data/api/api_url.dart';
import 'package:barber_app/utils/helper/ToastMsg/toast_message.dart';
import '../models/booking_model.dart';

class MyBookingsController extends GetxController {
  // Data Holder
  RxList<BookingModel> bookingList = <BookingModel>[].obs;
  
  // Loading States
  RxBool isFirstLoading = false.obs;
  RxBool isLoadMoreRunning = false.obs;
  
  // Pagination Config
  int _page = 1;
  final int _limit = 10;
  RxBool hasNextData = true.obs;
  
  // Scroll Controller
  late ScrollController scrollController;

  @override
  void onInit() {
    super.onInit();
    scrollController = ScrollController()..addListener(_scrollListener);
    getBookings();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void _scrollListener() {
    if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
      if (hasNextData.value && !isFirstLoading.value && !isLoadMoreRunning.value) {
        getBookings(isLoadMore: true);
      }
    }
  }

  Future<void> getBookings({bool isLoadMore = false}) async {
    if (isLoadMore) {
      isLoadMoreRunning.value = true;
    } else {
      isFirstLoading.value = true;
      _page = 1;
      hasNextData.value = true;
    }

    try {
      String url = "${ApiUrl.getMyBookings}?page=$_page&limit=$_limit";
      var response = await ApiClient.getData(url);
      
      var jsonResponse = response.body is String ? jsonDecode(response.body) : response.body;

      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        List data = jsonResponse['data'];
        List<BookingModel> newItems = data.map((e) => BookingModel.fromJson(e)).toList();

        if (newItems.isNotEmpty) {
          if (isLoadMore) {
            bookingList.addAll(newItems);
          } else {
            bookingList.assignAll(newItems);
          }
          _page++;
        } else {
          hasNextData.value = false;
        }

        if (newItems.length < _limit) {
          hasNextData.value = false;
        }
      } else {
        showCustomSnackBar(jsonResponse['message'] ?? "Failed to load bookings", isError: true);
      }
    } catch (e) {
      debugPrint("Error fetching bookings: $e");
    } finally {
      isFirstLoading.value = false;
      isLoadMoreRunning.value = false;
    }
  }

  String buildImageUrl(String path) {
    if (path.isEmpty) return "";
    if (path.startsWith('http')) return path;
    String base = ApiUrl.baseUrl.replaceAll("/api/v1/", "").replaceAll("/api/v1", "");
    return "$base$path";
  }
}
