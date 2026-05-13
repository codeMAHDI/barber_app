class SubscriptionModel {
  String? id;
  String? planName;
  String? billingCycle;
  double? price;
  double? discountPrice;
  double? discountPercentage;
  int? trialDays;
  List<String>? features;
  String? status;
  String? createdAt;
  String? updatedAt;

  SubscriptionModel({
    this.id,
    this.planName,
    this.billingCycle,
    this.price,
    this.discountPrice,
    this.discountPercentage,
    this.trialDays,
    this.features,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) =>
      SubscriptionModel(
        id: json["_id"],
        planName: json["planName"],
        billingCycle: json["billingCycle"],
        price: json["price"] != null ? (json["price"] as num).toDouble() : null,
        discountPrice: json["discountPrice"] != null
            ? (json["discountPrice"] as num).toDouble()
            : null,
        discountPercentage: json["discountPercentage"] != null
            ? (json["discountPercentage"] as num).toDouble()
            : null,
        trialDays: json["trialDays"],
        features: json["features"] == null
            ? []
            : List<String>.from(json["features"]!.map((x) => x)),
        status: json["status"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "planName": planName,
        "billingCycle": billingCycle,
        "price": price,
        "discountPrice": discountPrice,
        "discountPercentage": discountPercentage,
        "trialDays": trialDays,
        "features": features == null
            ? []
            : List<dynamic>.from(features!.map((x) => x)),
        "status": status,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
      };
}
