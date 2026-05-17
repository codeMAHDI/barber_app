class ProviderBookingModel {
  String? id;
  String? bookingDate;
  String? from;
  String? to;
  String? fullName;
  String? phoneNumber;
  String? status;
  String? createdAt;
  ProviderBusinessId? businessId;
  ProviderServiceId? serviceId;

  ProviderBookingModel({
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

  ProviderBookingModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    bookingDate = json['bookingDate'];
    from = json['from'];
    to = json['to'];
    fullName = json['fullName'];
    phoneNumber = json['phoneNumber'];
    status = json['status'];
    createdAt = json['createdAt'];
    businessId = json['businessId'] != null ? ProviderBusinessId.fromJson(json['businessId']) : null;
    serviceId = json['serviceId'] != null ? ProviderServiceId.fromJson(json['serviceId']) : null;
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'bookingDate': bookingDate,
      'from': from,
      'to': to,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'status': status,
      'createdAt': createdAt,
      'businessId': businessId?.toJson(),
      'serviceId': serviceId?.toJson(),
    };
  }
}

class ProviderBusinessId {
  String? id;
  String? shopOrBusinessName;
  String? location;
  String? image;
  double? avgRating;

  ProviderBusinessId({this.id, this.shopOrBusinessName, this.location, this.image, this.avgRating});

  ProviderBusinessId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    shopOrBusinessName = json['shopOrBusinessName'];
    location = json['location'];
    image = json['image'];
    avgRating = (json['avgRating'] ?? 0).toDouble();
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'shopOrBusinessName': shopOrBusinessName,
      'location': location,
      'image': image,
      'avgRating': avgRating,
    };
  }
}

class ProviderServiceId {
  String? id;
  String? serviceName;
  String? serviceType;
  List<String>? serviceImages;

  ProviderServiceId({this.id, this.serviceName, this.serviceType, this.serviceImages});

  ProviderServiceId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    serviceName = json['serviceName'];
    serviceType = json['serviceType'];
    serviceImages = json['serviceImages']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'serviceName': serviceName,
      'serviceType': serviceType,
      'serviceImages': serviceImages,
    };
  }
}
