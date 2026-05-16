class BookingModel {
  String? id;
  String? bookingDate;
  String? from;
  String? to;
  String? fullName;
  String? phoneNumber;
  String? status;
  String? createdAt;
  BusinessId? businessId;
  ServiceId? serviceId;

  BookingModel({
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

  BookingModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    bookingDate = json['bookingDate'];
    from = json['from'];
    to = json['to'];
    fullName = json['fullName'];
    phoneNumber = json['phoneNumber'];
    status = json['status'];
    createdAt = json['createdAt'];
    businessId = json['businessId'] != null ? BusinessId.fromJson(json['businessId']) : null;
    serviceId = json['serviceId'] != null ? ServiceId.fromJson(json['serviceId']) : null;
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

class BusinessId {
  String? id;
  String? shopOrBusinessName;
  String? location;
  String? image;
  double? avgRating;

  BusinessId({this.id, this.shopOrBusinessName, this.location, this.image, this.avgRating});

  BusinessId.fromJson(Map<String, dynamic> json) {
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

class ServiceId {
  String? id;
  String? serviceName;
  String? serviceType;
  List<String>? serviceImages;

  ServiceId({this.id, this.serviceName, this.serviceType, this.serviceImages});

  ServiceId.fromJson(Map<String, dynamic> json) {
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
