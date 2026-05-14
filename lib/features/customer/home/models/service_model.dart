import 'package:barber_app/features/provider/add_service/models/availability_model.dart';

class ServiceProviderModel {
  String? id;
  String? userName;
  String? email;
  String? category;

  ServiceProviderModel({this.id, this.userName, this.email, this.category});

  factory ServiceProviderModel.fromJson(Map<String, dynamic> json) {
    return ServiceProviderModel(
      id: json['_id'],
      userName: json['userName'],
      email: json['email'],
      category: json['category'],
    );
  }
}

class ServiceBusinessModel {
  String? id;
  String? shopOrBusinessName;
  String? description;
  String? category;
  String? location;
  String? latitude;
  String? longitude;
  double? avgRating;
  int? totalReviews;
  String? image;

  ServiceBusinessModel({
    this.id,
    this.shopOrBusinessName,
    this.description,
    this.category,
    this.location,
    this.latitude,
    this.longitude,
    this.avgRating,
    this.totalReviews,
    this.image,
  });

  factory ServiceBusinessModel.fromJson(Map<String, dynamic> json) {
    return ServiceBusinessModel(
      id: json['_id'] ?? json['id'],
      shopOrBusinessName: json['shopOrBusinessName'],
      description: json['description'],
      category: json['category'],
      location: json['location'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      avgRating: json['avgRating'] != null
          ? double.tryParse(json['avgRating'].toString())
          : null,
      totalReviews: json['totalReviews'] != null
          ? int.tryParse(json['totalReviews'].toString())
          : null,
      image: json['image'],
    );
  }
}

class ServiceModel {
  String? id;
  ServiceBusinessModel? selectBusiness;
  String? serviceName;
  String? serviceType;
  double? servicePrice;
  String? serviceDuration;
  List<String> serviceImages;
  String? serviceStatus;
  List<AvailabilityModel> availability;
  bool? isBooking;
  ServiceProviderModel? serviceProviderId;
  String? createdAt;

  ServiceModel({
    this.id,
    this.selectBusiness,
    this.serviceName,
    this.serviceType,
    this.servicePrice,
    this.serviceDuration,
    this.serviceImages = const [],
    this.serviceStatus,
    this.availability = const [],
    this.isBooking,
    this.serviceProviderId,
    this.createdAt,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    // Parse serviceImages
    List<String> images = [];
    if (json['serviceImages'] != null) {
      images = List<String>.from(json['serviceImages']);
    }

    // Parse availability
    List<AvailabilityModel> availList = [];
    if (json['availability'] != null) {
      availList = (json['availability'] as List)
          .map((e) => AvailabilityModel.fromJson(e))
          .toList();
    }

    return ServiceModel(
      id: json['_id'],
      selectBusiness: json['selectBusiness'] != null
          ? ServiceBusinessModel.fromJson(json['selectBusiness'])
          : null,
      serviceName: json['serviceName'],
      serviceType: json['serviceType'],
      servicePrice: json['servicePrice'] != null
          ? double.tryParse(json['servicePrice'].toString())
          : null,
      serviceDuration: json['serviceDuration'],
      serviceImages: images,
      serviceStatus: json['serviceStatus'],
      availability: availList,
      isBooking: json['isBooking'],
      serviceProviderId: json['serviceProviderId'] != null
          ? ServiceProviderModel.fromJson(json['serviceProviderId'])
          : null,
      createdAt: json['createdAt'],
    );
  }
}
