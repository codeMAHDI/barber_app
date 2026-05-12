class ProfileModel {
  String? id;
  String? userName;
  String? email;
  bool? isVerify;
  String? role;
  String? country;
  String? dateOfBirth;
  String? image;
  String? phone;
  String? category;
  String? description;
  String? location;
  String? shopOrBusinessName;
  String? createdAt;
  String? updatedAt;

  bool? isBusinessCreated;

  ProfileModel({
    this.id,
    this.userName,
    this.email,
    this.isVerify,
    this.role,
    this.country,
    this.dateOfBirth,
    this.image,
    this.phone,
    this.category,
    this.description,
    this.location,
    this.shopOrBusinessName,
    this.createdAt,
    this.updatedAt,
    this.isBusinessCreated,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
        id: json["_id"],
        userName: json["userName"],
        email: json["email"],
        isVerify: json["isVerify"],
        role: json["role"],
        country: json["country"],
        dateOfBirth: json["dateOfBirth"],
        image: json["image"],
        phone: json["phone"],
        category: json["category"],
        description: json["description"],
        location: json["location"],
        shopOrBusinessName: json["shopOrBusinessName"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        isBusinessCreated: json["isBusinessCreated"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userName": userName,
        "email": email,
        "isVerify": isVerify,
        "role": role,
        "country": country,
        "dateOfBirth": dateOfBirth,
        "image": image,
        "phone": phone,
        "category": category,
        "description": description,
        "location": location,
        "shopOrBusinessName": shopOrBusinessName,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "isBusinessCreated": isBusinessCreated,
      };
}
