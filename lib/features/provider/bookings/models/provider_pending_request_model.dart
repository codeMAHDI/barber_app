class ProviderPendingRequestModel {
  String? id;
  String? bookingDate;
  String? from;
  String? to;
  String? fullName;
  String? phoneNumber;
  String? status;
  String? createdAt;
  ProviderPendingBusiness? businessId;
  ProviderPendingService? serviceId;

  ProviderPendingRequestModel({
    this.id,
    this.bookingDate,
    this.from,
    this.to,
    this.fullName,
    this.phoneNumber,
    this.status,
    this.createdAt,
    this.businessId,
    this.serviceId,
  });

  ProviderPendingRequestModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    bookingDate = json['bookingDate'];
    from = json['from'];
    to = json['to'];
    fullName = json['fullName'];
    phoneNumber = json['phoneNumber'];
    status = json['status'];
    createdAt = json['createdAt'];
    businessId = json['businessId'] != null ? ProviderPendingBusiness.fromJson(json['businessId']) : null;
    serviceId = json['serviceId'] != null ? ProviderPendingService.fromJson(json['serviceId']) : null;
  }
}

class ProviderPendingBusiness {
  String? id;
  String? shopOrBusinessName;
  String? location;
  String? image;
  double? avgRating;

  ProviderPendingBusiness({this.id, this.shopOrBusinessName, this.location, this.image, this.avgRating});

  ProviderPendingBusiness.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    shopOrBusinessName = json['shopOrBusinessName'];
    location = json['location'];
    image = json['image'];
    avgRating = (json['avgRating'] ?? 0).toDouble();
  }
}

class ProviderPendingService {
  String? id;
  String? serviceName;
  String? serviceType;
  List<String>? serviceImages;

  ProviderPendingService({this.id, this.serviceName, this.serviceType, this.serviceImages});

  ProviderPendingService.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    serviceName = json['serviceName'];
    serviceType = json['serviceType'];
    serviceImages = json['serviceImages']?.cast<String>();
  }
}
