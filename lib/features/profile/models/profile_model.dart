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
  String? createdAt;
  String? updatedAt;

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
    this.createdAt,
    this.updatedAt,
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
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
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
        "createdAt": createdAt,
        "updatedAt": updatedAt,
      };
}
