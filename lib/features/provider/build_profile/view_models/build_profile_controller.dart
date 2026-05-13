import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

import 'package:barber_app/core/app_routes/app_routes.dart';
import 'package:barber_app/data/api/api_client.dart';
import 'package:barber_app/data/api/api_url.dart';
import 'package:barber_app/utils/helper/ToastMsg/toast_message.dart';
import 'package:barber_app/utils/helper/token_manager/token_manager.dart';

class BuildProfileController extends GetxController {
  // 1. Variables
  RxBool isSubmitting = false.obs;
  RxInt descCharCount = 0.obs;
  
  RxString latitude = "".obs;
  RxString longitude = "".obs;
  RxString avgRating = "0".obs;
  RxString totalReviews = "0".obs;
  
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

  // Google Places API logic
  final String _googleApiKey = 'AIzaSyDjCp_VhWICcD18znGPP6cySn2TNTisju4';

  Future<Iterable<Map<String, dynamic>>> getSuggestions(String input) async {
    if (input.isEmpty) return const Iterable<Map<String, dynamic>>.empty();

    String request = 'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=$_googleApiKey';
    try {
      var response = await http.get(Uri.parse(request));
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        if (data['status'] == 'OK') {
          return List<Map<String, dynamic>>.from(data['predictions']);
        }
      }
    } catch (e) {
      debugPrint("Autocomplete Exception: $e");
    }
    return const Iterable<Map<String, dynamic>>.empty();
  }

  Future<void> getPlaceDetails(String placeId, String description) async {
    String request = 'https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=$_googleApiKey';
    try {
      var response = await http.get(Uri.parse(request));
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        if (data['status'] == 'OK') {
          var result = data['result'];
          var location = result['geometry']['location'];
          locationController.text = description;
          latitude.value = location['lat'].toString();
          longitude.value = location['lng'].toString();
          
          if (result['rating'] != null) {
            avgRating.value = result['rating'].toString();
          } else {
            avgRating.value = "0";
          }
          
          if (result['user_ratings_total'] != null) {
            totalReviews.value = result['user_ratings_total'].toString();
          } else {
            totalReviews.value = "0";
          }

          // Auto-fill Shop Name
          if (result['name'] != null) {
            shopOrBusinessNameController.text = result['name'];
          }

          // Auto-fill Description
          if (result['editorial_summary'] != null && result['editorial_summary']['overview'] != null) {
            descriptionController.text = result['editorial_summary']['overview'];
            descCharCount.value = descriptionController.text.length;
          } else {
            descriptionController.text = result['formatted_address'] ?? description;
            descCharCount.value = descriptionController.text.length;
          }

          // Auto-fill Image
          if (result['photos'] != null && result['photos'].isNotEmpty) {
            var photoRef = result['photos'][0]['photo_reference'];
            String photoUrl = 'https://maps.googleapis.com/maps/api/place/photo?maxwidth=800&photo_reference=$photoRef&key=$_googleApiKey';
            
            try {
              var photoRes = await http.get(Uri.parse(photoUrl));
              if (photoRes.statusCode == 200) {
                File tempFile = File('${Directory.systemTemp.path}/place_${DateTime.now().millisecondsSinceEpoch}.jpg');
                await tempFile.writeAsBytes(photoRes.bodyBytes);
                selectedImage.value = tempFile;
              }
            } catch (imgError) {
              debugPrint("Failed to download place image: $imgError");
            }
          }
        }
      }
    } catch (e) {
      debugPrint("Details Exception: $e");
    }
  }

  // 2. Method
  Future<void> completeSetup() async {
    // Input Validation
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

    // Loading Start
    isSubmitting.value = true;

    try {
      // Request Body
      Map<String, String> body = {
        "shopOrBusinessName": shopOrBusinessNameController.text.trim(),
        "location": locationController.text.trim(),
        "category": categoryController.text.trim(),
        "description": descriptionController.text.trim(),
        "latitude": latitude.value,
        "longitude": longitude.value,
        "avgRating": avgRating.value,
        "totalReviews": totalReviews.value,
      };

      dynamic response; 

      // Multipart
      response = await ApiClient.postMultipartData(
        ApiUrl.createBusiness, 
        body, 
        multipartBody: [MultipartBody("image", selectedImage.value!)]
      );

      // Decoding
      var jsonResponse = response.body is String 
          ? jsonDecode(response.body) 
          : response.body;

      // Status Check
      if (response.statusCode == 200 || response.statusCode == 201) {
        // Success Logic
        String successMsg = jsonResponse['message'] ?? "Profile setup completed successfully";
        showCustomSnackBar(successMsg, isError: false);
        
        await TokenManager.setBusinessCreated(true);
        bool isFoundedMember = await TokenManager.isFoundedMember();
        if (!isFoundedMember) {
          Get.offAllNamed(AppRoutes.membershipScreen);
        } else {
          Get.offAllNamed(AppRoutes.providerNavBar); 
        }
      } else {
        //  Error Handling
        String errorMsg = jsonResponse['message'] ?? "Submission failed";
        showCustomSnackBar(errorMsg, isError: true);
      }

    } catch (e) {
      //  Exception Handling
      debugPrint("Error in completeSetup: $e");
      showCustomSnackBar("Something went wrong", isError: true);
    } finally {
      //  Stop Loading
      isSubmitting.value = false;
    }
  }
}

