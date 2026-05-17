class ProviderBusinessModel {
  bool? success;
  String? message;
  ProviderBusinessData? data;

  ProviderBusinessModel({this.success, this.message, this.data});

  ProviderBusinessModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? ProviderBusinessData.fromJson(json['data']) : null;
  }
}

class ProviderBusinessData {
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

  ProviderBusinessData({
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

  ProviderBusinessData.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    shopOrBusinessName = json['shopOrBusinessName'];
    description = json['description'];
    category = json['category'];
    location = json['location'];
    latitude = json['latitude']?.toString();
    longitude = json['longitude']?.toString();
    avgRating = (json['avgRating'] ?? 0).toDouble();
    totalReviews = json['totalReviews'] is int ? json['totalReviews'] : (json['totalReviews'] as num?)?.toInt();
    image = json['image'];
  }
}
