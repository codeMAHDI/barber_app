class ProviderMyServicesModel {
  String? id;
  ProviderMyBusiness? selectBusiness;
  String? serviceName;
  String? serviceType;
  double? servicePrice;
  String? serviceDuration;
  List<String>? serviceImages;
  String? serviceStatus;
  bool? isBooking;
  ProviderMyServiceProvider? serviceProviderId;
  String? createdAt;

  ProviderMyServicesModel({
    this.id,
    this.selectBusiness,
    this.serviceName,
    this.serviceType,
    this.servicePrice,
    this.serviceDuration,
    this.serviceImages,
    this.serviceStatus,
    this.isBooking,
    this.serviceProviderId,
    this.createdAt,
  });

  ProviderMyServicesModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    selectBusiness = json['selectBusiness'] != null
        ? ProviderMyBusiness.fromJson(json['selectBusiness'])
        : null;
    serviceName = json['serviceName'];
    serviceType = json['serviceType'];
    servicePrice = json['servicePrice'] != null ? (json['servicePrice'] as num).toDouble() : null;
    serviceDuration = json['serviceDuration']?.toString();
    serviceImages = json['serviceImages']?.cast<String>();
    serviceStatus = json['serviceStatus'];
    isBooking = json['isBooking'];
    serviceProviderId = json['serviceProviderId'] != null
        ? ProviderMyServiceProvider.fromJson(json['serviceProviderId'])
        : null;
    createdAt = json['createdAt'];
  }
}

class ProviderMyBusiness {
  String? id;
  String? shopOrBusinessName;
  String? description;
  String? category;
  String? location;
  double? avgRating;
  int? totalReviews;
  String? image;

  ProviderMyBusiness({
    this.id,
    this.shopOrBusinessName,
    this.description,
    this.category,
    this.location,
    this.avgRating,
    this.totalReviews,
    this.image,
  });

  ProviderMyBusiness.fromJson(Map<String, dynamic> json) {
    id = json['_id'] ?? json['id'];
    shopOrBusinessName = json['shopOrBusinessName'];
    description = json['description'];
    category = json['category'];
    location = json['location'];
    avgRating = (json['avgRating'] ?? 0).toDouble();
    totalReviews = json['totalReviews'] is int ? json['totalReviews'] : (json['totalReviews'] as num?)?.toInt();
    image = json['image'];
  }
}

class ProviderMyServiceProvider {
  String? id;
  String? userName;
  String? email;

  ProviderMyServiceProvider({this.id, this.userName, this.email});

  ProviderMyServiceProvider.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    userName = json['userName'];
    email = json['email'];
  }
}
