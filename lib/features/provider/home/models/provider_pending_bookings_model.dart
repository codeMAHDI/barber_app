import 'provider_booking_model.dart';

class ProviderPendingBookingsModel {
  bool? success;
  String? message;
  Meta? meta;
  List<ProviderBookingModel>? data;

  ProviderPendingBookingsModel({this.success, this.message, this.meta, this.data});

  ProviderPendingBookingsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
    if (json['data'] != null) {
      data = <ProviderBookingModel>[];
      json['data'].forEach((v) {
        data!.add(ProviderBookingModel.fromJson(v));
      });
    }
  }
}

class Meta {
  int? currentPage;
  int? totalPages;
  int? totalBookings;
  int? limit;

  Meta({this.currentPage, this.totalPages, this.totalBookings, this.limit});

  Meta.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    totalPages = json['totalPages'];
    totalBookings = json['totalBookings'];
    limit = json['limit'];
  }
}
