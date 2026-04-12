import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

import 'package:barber_app/core/app_routes/app_routes.dart';
import 'package:barber_app/data/api/api_client.dart';
import 'package:barber_app/data/api/api_url.dart';
import 'package:barber_app/utils/helper/ToastMsg/toast_message.dart';

class BuildProfileController extends GetxController {
  // 1. Variables
  RxBool isSubmitting = false.obs;
  RxInt descCharCount = 0.obs;
  
  TextEditingController shopOrBusinessNameController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  
  Rxn<File> selectedImage = Rxn<File>();

  @override
  void dispose() {
    shopOrBusinessNameController.dispose();
    locationController.dispose();
    categoryController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void onDescriptionChanged(String val) {
    descCharCount.value = val.length;
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  // 2. Method
  Future<void> completeSetup() async {
    // [Step 1] Input Validation
    if (shopOrBusinessNameController.text.trim().isEmpty || 
        locationController.text.trim().isEmpty ||
        categoryController.text.trim().isEmpty ||
        descriptionController.text.trim().isEmpty) {
      showCustomSnackBar("All fields must be filled", isError: true);
      return;
    }

    if (selectedImage.value == null) {
      showCustomSnackBar("Please select a profile image", isError: true);
      return;
    }

    // [Step 2] Loading Start
    isSubmitting.value = true;

    try {
      // [Step 3] Prepare Request Body
      Map<String, String> body = {
        "shopOrBusinessName": shopOrBusinessNameController.text.trim(),
        "location": locationController.text.trim(),
        "category": categoryController.text.trim(),
        "description": descriptionController.text.trim(),
      };

      dynamic response; 

      // [Step 4] Logic: Multipart (Image)
      response = await ApiClient.patchMultipartData(
        ApiUrl.setupProfile, 
        body, 
        multipartBody: [MultipartBody("image", selectedImage.value!)]
      );

      // [Step 5] Universal Decoding
      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      // [Step 6] Status Check
      if (response.statusCode == 200 || response.statusCode == 201) {
        // [Step 7] Success Logic
        String successMsg = jsonResponse['message'] ?? "Profile setup completed successfully";
        showCustomSnackBar(successMsg, isError: false);
        
        Get.offAllNamed(AppRoutes.providerNavBar); 
      } else {
        // [Step 8] API Error Handling
        String errorMsg = jsonResponse['message'] ?? "Submission failed";
        showCustomSnackBar(errorMsg, isError: true);
      }

    } catch (e) {
      // [Step 9] Exception Handling
      debugPrint("Error in completeSetup: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      // [Step 10] Stop Loading
      isSubmitting.value = false;
    }
  }
}

