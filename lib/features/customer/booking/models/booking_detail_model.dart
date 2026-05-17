class BookingDetailModel {
  bool? success;
  String? message;
  BookingDetailData? data;

  BookingDetailModel({this.success, this.message, this.data});

  BookingDetailModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? BookingDetailData.fromJson(json['data']) : null;
  }
}

class BookingDetailData {
  String? id;
  UserDetail? userId;
  ServiceDetail? serviceId;
  BusinessDetail? businessId;
  ProviderDetail? serviceProviderId;
  String? bookingDate;
  String? from;
  String? to;
  String? fullName;
  String? phoneNumber;
  String? notes;
  String? seatNumber;
  String? status;
  String? createdAt;
  String? updatedAt;

  BookingDetailData({
    this.id,
    this.userId,
    this.serviceId,
    this.businessId,
    this.serviceProviderId,
    this.bookingDate,
    this.from,
    this.to,
    this.fullName,
    this.phoneNumber,
    this.notes,
    this.seatNumber,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  BookingDetailData.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    userId = json['userId'] != null ? UserDetail.fromJson(json['userId']) : null;
    serviceId = json['serviceId'] != null ? ServiceDetail.fromJson(json['serviceId']) : null;
    businessId = json['businessId'] != null ? BusinessDetail.fromJson(json['businessId']) : null;
    serviceProviderId = json['serviceProviderId'] != null ? ProviderDetail.fromJson(json['serviceProviderId']) : null;
    bookingDate = json['bookingDate'];
    from = json['from'];
    to = json['to'];
    fullName = json['fullName'];
    phoneNumber = json['phoneNumber'];
    notes = json['notes'];
    seatNumber = json['seatNumber'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userId': userId?.toJson(),
      'serviceId': serviceId?.toJson(),
      'businessId': businessId?.toJson(),
      'serviceProviderId': serviceProviderId?.toJson(),
      'bookingDate': bookingDate,
      'from': from,
      'to': to,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'notes': notes,
      'seatNumber': seatNumber,
      'status': status,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class UserDetail {
  String? id;
  String? userName;
  String? email;

  UserDetail({this.id, this.userName, this.email});

  UserDetail.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    userName = json['userName'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userName': userName,
      'email': email,
    };
  }
}

class ServiceDetail {
  String? id;
  String? selectBusiness;
  String? serviceName;
  String? serviceType;
  int? servicePrice;
  String? serviceDuration;
  List<String>? serviceImages;
  String? serviceStatus;
  List<AvailabilitySlot>? availability;
  bool? isBooking;
  String? serviceProviderId;
  String? createdAt;
  String? updatedAt;

  ServiceDetail({
    this.id,
    this.selectBusiness,
    this.serviceName,
    this.serviceType,
    this.servicePrice,
    this.serviceDuration,
    this.serviceImages,
    this.serviceStatus,
    this.availability,
    this.isBooking,
    this.serviceProviderId,
    this.createdAt,
    this.updatedAt,
  });

  ServiceDetail.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    selectBusiness = json['selectBusiness'];
    serviceName = json['serviceName'];
    serviceType = json['serviceType'];
    servicePrice = json['servicePrice'] is int ? json['servicePrice'] : (json['servicePrice'] as num?)?.toInt();
    serviceDuration = json['serviceDuration']?.toString();
    serviceImages = json['serviceImages']?.cast<String>();
    serviceStatus = json['serviceStatus'];
    if (json['availability'] != null) {
      availability = <AvailabilitySlot>[];
      json['availability'].forEach((v) {
        availability!.add(AvailabilitySlot.fromJson(v));
      });
    }
    isBooking = json['isBooking'];
    serviceProviderId = json['serviceProviderId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'selectBusiness': selectBusiness,
      'serviceName': serviceName,
      'serviceType': serviceType,
      'servicePrice': servicePrice,
      'serviceDuration': serviceDuration,
      'serviceImages': serviceImages,
      'serviceStatus': serviceStatus,
      'availability': availability?.map((v) => v.toJson()).toList(),
      'isBooking': isBooking,
      'serviceProviderId': serviceProviderId,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class AvailabilitySlot {
  String? date;
  String? availableSeats;
  List<SlotTime>? slots;
  String? id;

  AvailabilitySlot({this.date, this.availableSeats, this.slots, this.id});

  AvailabilitySlot.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    availableSeats = json['availableSeats']?.toString();
    if (json['slots'] != null) {
      slots = <SlotTime>[];
      json['slots'].forEach((v) {
        slots!.add(SlotTime.fromJson(v));
      });
    }
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'availableSeats': availableSeats,
      'slots': slots?.map((v) => v.toJson()).toList(),
      '_id': id,
    };
  }
}

class SlotTime {
  String? from;
  String? to;
  String? id;

  SlotTime({this.from, this.to, this.id});

  SlotTime.fromJson(Map<String, dynamic> json) {
    from = json['from'];
    to = json['to'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    return {
      'from': from,
      'to': to,
      '_id': id,
    };
  }
}

class BusinessDetail {
  String? id;
  String? userId;
  String? shopOrBusinessName;
  String? description;
  String? category;
  String? location;
  String? latitude;
  String? longitude;
  double? avgRating;
  int? totalReviews;
  String? image;
  String? createdAt;
  String? updatedAt;

  BusinessDetail({
    this.id,
    this.userId,
    this.shopOrBusinessName,
    this.description,
    this.category,
    this.location,
    this.latitude,
    this.longitude,
    this.avgRating,
    this.totalReviews,
    this.image,
    this.createdAt,
    this.updatedAt,
  });

  BusinessDetail.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    userId = json['userId'];
    shopOrBusinessName = json['shopOrBusinessName'];
    description = json['description'];
    category = json['category'];
    location = json['location'];
    latitude = json['latitude']?.toString();
    longitude = json['longitude']?.toString();
    avgRating = (json['avgRating'] ?? 0).toDouble();
    totalReviews = json['totalReviews'] is int ? json['totalReviews'] : (json['totalReviews'] as num?)?.toInt();
    image = json['image'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userId': userId,
      'shopOrBusinessName': shopOrBusinessName,
      'description': description,
      'category': category,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'avgRating': avgRating,
      'totalReviews': totalReviews,
      'image': image,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class ProviderDetail {
  String? id;
  String? userName;
  String? email;

  ProviderDetail({this.id, this.userName, this.email});

  ProviderDetail.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    userName = json['userName'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'userName': userName,
      'email': email,
    };
  }
}
