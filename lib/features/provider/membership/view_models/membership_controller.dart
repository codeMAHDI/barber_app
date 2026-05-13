import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:barber_app/data/api/api_client.dart';
import 'package:barber_app/data/api/api_url.dart';
import 'package:barber_app/utils/helper/ToastMsg/toast_message.dart';
import 'package:barber_app/utils/helper/token_manager/token_manager.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import '../models/subscription_model.dart';

class MembershipController extends GetxController {
  //  Variables
  RxBool isLoading = false.obs;
  RxList<SubscriptionModel> subscriptionList = <SubscriptionModel>[].obs;
  RxBool isFoundedMember = false.obs;
  RxnString selectedPlanId = RxnString();
  RxString activePlanId = "".obs;
  RxString subscribingPlanId = "".obs;

  void selectPlan(String id) {
    selectedPlanId.value = id;
    debugPrint("=====> Selected Plan ID: $id <=====");
  }

  @override
  void onInit() {
    super.onInit();
    _checkMembershipStatus();
    _loadActivePlan();
  }

  Future<void> _loadActivePlan() async {
    String? planId = await TokenManager.getActivePlanId();
    if (planId != null && planId.isNotEmpty) {
      activePlanId.value = planId;
    }
  }

  Future<void> _checkMembershipStatus() async {
    isFoundedMember.value = await TokenManager.isFoundedMember();
    if (!isFoundedMember.value) {
      fetchSubscriptions();
    }
  }

  //  Method
  Future<void> fetchSubscriptions() async {
    //  Loading Start
    isLoading.value = true;

    try {
      //  API Call
      var response = await ApiClient.getData(ApiUrl.getAllSubscriptions);

      //  Universal Decoding (Safe for String or Map)
      var jsonResponse = response.body is String
          ? jsonDecode(response.body)
          : response.body;

      //  Status Check
      if (response.statusCode == 200 && jsonResponse['success'] == true) {
        //  Data Parsing
        var data = jsonResponse['data'];

        if (data != null) {
          List<dynamic> listData = data;
          subscriptionList.assignAll(
              listData.map((e) => SubscriptionModel.fromJson(e)).toList());
        }
      } else {
        //  API Error Handling
        String errorMessage = jsonResponse['message'] ?? "Failed to load data";
        showCustomSnackBar(errorMessage, isError: true);
      }
    } catch (e) {
      //  Exception Handling
      debugPrint("Error in fetchSubscriptions: $e");
      showCustomSnackBar("Something went wrong!", isError: true);
    } finally {
      //  Stop Loading
      isLoading.value = false;
    }
  }

  void onTrialTapped(SubscriptionModel plan) {
    Get.snackbar("Trial", "Starting trial for ${plan.planName}...");
  }

  void onSubscribeTapped(SubscriptionModel plan) {
    if (plan.id == null) return;
    _subscribeToPlan(plan.id!);
  }

  Future<void> _subscribeToPlan(String planId) async {
    subscribingPlanId.value = planId;
    try {
      var response = await ApiClient.postData(
        "${ApiUrl.selectPlan}$planId", 
        jsonEncode({}), 
      );

      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      if (response.statusCode == 200 || response.statusCode == 201) {
        String checkoutUrl = jsonResponse['url'] ?? "";
        if (checkoutUrl.isNotEmpty) {
          // Open WebView
          Get.toNamed(AppRoutes.stripeCheckoutScreen, arguments: {
            'url': checkoutUrl,
            'planId': planId,
          });
        } else {
          showCustomSnackBar("Checkout URL not received", isError: true);
        }
      } else {
        String errorMsg = jsonResponse['message'] ?? "Failed to initialize payment";
        showCustomSnackBar(errorMsg, isError: true);
      }
    } catch (e) {
      debugPrint("Error in subscribeToPlan: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      subscribingPlanId.value = "";
    }
  }
}
