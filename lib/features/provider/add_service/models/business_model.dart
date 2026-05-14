class BusinessModel {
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

  BusinessModel({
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

  factory BusinessModel.fromJson(Map<String, dynamic> json) {
    return BusinessModel(
      id: json['_id'] ?? json['id'],
      shopOrBusinessName: json['shopOrBusinessName'],
      description: json['description'],
      category: json['category'],
      location: json['location'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      avgRating: json['avgRating'] != null ? double.parse(json['avgRating'].toString()) : null,
      totalReviews: json['totalReviews'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'shopOrBusinessName': shopOrBusinessName,
      'description': description,
      'category': category,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'avgRating': avgRating,
      'totalReviews': totalReviews,
      'image': image,
    };
  }
}
