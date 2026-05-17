import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:barber_app/data/api/api_client.dart';
import 'package:barber_app/data/api/api_url.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import 'package:barber_app/utils/helper/ToastMsg/toast_message.dart';
import '../models/provider_my_services_model.dart';

class ProviderServicesController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  RxString searchQuery = "".obs;

  // Data Holder
  RxList<ProviderMyServicesModel> servicesList = <ProviderMyServicesModel>[].obs;
  
  // Loading States
  RxBool isFirstLoading = false.obs;
  RxBool isLoadMoreRunning = false.obs;
  
  // Pagination Config
  int _page = 1; 
  final int _limit = 10;
  RxBool hasNextData = true.obs;

  // Scroll Controller (UI তে ListView তে বসাতে হবে)
  late ScrollController scrollController;

  @override
  void onInit() {
    super.onInit();
    
    // [Setup] Scroll Controller Listener
    scrollController = ScrollController();
    scrollController.addListener(_scrollListener);
    
    searchController.addListener(() {
      searchQuery.value = searchController.text;
    });

    // [Initial Call]
    getServicesList();
  }

  @override
  void onClose() {
    searchController.dispose();
    scrollController.dispose();
    super.onClose();
  }

  // [Logic] স্ক্রল ডিটেক্টর
  void _scrollListener() {
    if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
      // যদি ইউজার একদম নিচে চলে আসে এবং আরও ডাটা থাকে
      if (hasNextData.value && !isFirstLoading.value && !isLoadMoreRunning.value) {
        getServicesList(isLoadMore: true);
      }
    }
  }

  // ==========================================
  // Universal Method (Handle Both)
  // ==========================================
  Future<void> getServicesList({bool isLoadMore = false}) async {
    // [Step A] Loading Logic সেটআপ
    if (isLoadMore) {
      isLoadMoreRunning.value = true;
    } else {
      isFirstLoading.value = true;
      _page = 1; // রিফ্রেশ বা প্রথম লোডে পেজ ১ এ রিসেট হবে
      hasNextData.value = true; // রিসেট
    }

    try {
      // [Step B] API URL (Dynamic Page Number)
      String url = "${ApiUrl.getProviderServices}?page=$_page&limit=$_limit";
      
      var response = await ApiClient.getData(url);

      // [Step C] Decoding
      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        
        // [Step D] Data Parsing
        List data = jsonResponse['data'];
        List<ProviderMyServicesModel> newItems = data.map((e) => ProviderMyServicesModel.fromJson(e)).toList();

        // [Step E] Pagination Logic
        if (newItems.isNotEmpty) {
          if (isLoadMore) {
            servicesList.addAll(newItems); // আগের ডাটার সাথে যোগ করো
          } else {
            servicesList.assignAll(newItems); // আগের সব মুছে নতুন ডাটা বসাও
          }
          
          // পেজ বাড়াও পরের কলের জন্য
          _page++; 
        } else {
          // যদি ডাটা না আসে, মানে আর ডাটা নেই
          hasNextData.value = false;
        }

        // [Optional] যদি ডাটা লিমিটের চেয়ে কম আসে, তারমানে এটাই শেষ পেজ
        if (newItems.length < _limit) {
          hasNextData.value = false;
        }

      } else {
        // Error handling
        showCustomSnackBar(jsonResponse['message'] ?? "Failed to fetch services");
      }
    } catch (e) {
      debugPrint("Error fetching services: $e");
    } finally {
      // [Step F] Stop Loaders
      isFirstLoading.value = false;
      isLoadMoreRunning.value = false;
    }
  }

  // Filtered computed list for search
  List<ProviderMyServicesModel> get filteredServices {
    if (searchQuery.value.isEmpty) {
      return servicesList;
    }
    return servicesList.where((service) {
      return (service.serviceName ?? "").toLowerCase().contains(searchQuery.value.toLowerCase()) ||
             (service.serviceType ?? "").toLowerCase().contains(searchQuery.value.toLowerCase());
    }).toList();
  }

  void onAddServiceTapped() {
    Get.toNamed(AppRoutes.addServiceScreen);
  }

  String buildImageUrl(String path) {
    if (path.isEmpty) return "";
    if (path.startsWith('http')) return path;
    String base = ApiUrl.baseUrl.replaceAll("/api/v1/", "").replaceAll("/api/v1", "");
    return "$base$path";
  }
}
