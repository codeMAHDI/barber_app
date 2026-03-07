import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';

class ServiceModel {
  final String id;
  final String price;
  final String duration;
  final String serviceName;
  final String category;
  final String location;
  final String description;
  final String imagePath;

  ServiceModel({
    required this.id,
    required this.price,
    required this.duration,
    required this.serviceName,
    required this.category,
    required this.location,
    required this.description,
    required this.imagePath,
  });
}

class ProviderServicesController extends GetxController {
  final RxInt selectedTabIndex = 0.obs;
  final TextEditingController searchController = TextEditingController();

  final List<String> categories = [
    AppStrings.allServices,
    AppStrings.barber,
    AppStrings.lashes,
    AppStrings.massage,
    AppStrings.facial,
  ];

  final RxList<ServiceModel> allServices = <ServiceModel>[
    ServiceModel(
      id: "1",
      price: "\$120",
      duration: "45 min",
      serviceName: "Elite Grooming Co.",
      category: "Barber",
      location: "New York",
      description: "Precision cuts and premium styling services for the...",
      imagePath: "assets/images/onboarding1.png",
    ),
    ServiceModel(
      id: "2",
      price: "\$75",
      duration: "60 min",
      serviceName: "Lush Lashes Studio",
      category: "Lashes",
      location: "Brooklyn",
      description: "Full lash sets and maintenance for a glamorous...",
      imagePath: "assets/images/onboarding2.png",
    ),
    ServiceModel(
      id: "3",
      price: "\$150",
      duration: "90 min",
      serviceName: "Zen Therapy Spa",
      category: "Massage",
      location: "New York",
      description: "Intense pressure therapy designed to release chronic...",
      imagePath: "assets/images/onboarding3.png",
    ),
    ServiceModel(
      id: "4",
      price: "\$110",
      duration: "50 min",
      serviceName: "Glow Aesthetics",
      category: "Facial",
      location: "Manhattan",
      description: "Radiance-boosting treatment using organic serums for...",
      imagePath: "assets/images/onboarding1.png",
    ),
  ].obs;

  void onTabChanged(int index) {
    selectedTabIndex.value = index;
  }

  void onMoreOptionsTapped() {
    Get.snackbar("More Options", "Opening more options menu...");
  }

  void onAddServiceTapped() {
    Get.toNamed(AppRoutes.addServiceScreen);
  }
}
