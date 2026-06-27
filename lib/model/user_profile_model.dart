

class UserProfileResponse {
  int? status;
  UserProfileData? data;

  UserProfileResponse({this.status, this.data});

  factory UserProfileResponse.fromJson(Map<String, dynamic> json) {
    return UserProfileResponse(
      status: json["success"] == true ? 200 : 500,
      data: json["user"] != null
          ? UserProfileData(user: User.fromJson(json["user"]))
          : null,
    );
  }
}

class UserProfileData {
  User? user;

  UserProfileData({this.user});
}



class User {
  final String? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? companyName;
  final String? city;
  final String? state;
  final String? address;
  final String? gst;
  final String? type;
  final String? status;

  /// ✅ CORRECT MAPPING
  final String? image;
  final String? signature;

  User({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.companyName,
    this.city,
    this.state,
    this.address,
    this.gst,
    this.type,
    this.status,
    this.image,
    this.signature,
  });

  /// 🔥 JSON PARSE
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["_id"]?.toString(),
      name: json["name"]?.toString(),
      email: json["email"]?.toString(),
      phone: json["phone"]?.toString(),
      companyName: json["company"]?.toString(),
      city: json["city"]?.toString(),
      state: json["state"]?.toString(),
      address: json["address"]?.toString(),
      gst: json["gst"]?.toString(),
      type: json["type"]?.toString(),
      status: json["status"]?.toString(),

      /// 🔥 IMPORTANT FIX
      image: json["profileImage"]?["url"]?.toString(),
      signature: json["signature"]?["url"]?.toString(),
    );
  }

  /// ✅ COPY WITH (INSIDE CLASS)
  User copyWith({
    String? image,
    String? signature,
  }) {
    return User(
      id: id,
      name: name,
      email: email,
      phone: phone,
      companyName: companyName,
      city: city,
      state: state,
      address: address,
      gst: gst,
      type: type,
      status: status,
      image: image ?? this.image,
      signature: signature ?? this.signature,
    );
  }

  /// UI helper
  String get displayName {
    final nm = (name ?? "").trim();
    return nm.isNotEmpty ? nm : "User";
  }
}
class AddressDetails {
  final String? streetAddress;
  final String? city;
  final String? state;
  final String? zipCode;

  AddressDetails({
    this.streetAddress,
    this.city,
    this.state,
    this.zipCode,
  });

  factory AddressDetails.fromJson(Map<String, dynamic> json) {
    return AddressDetails(
      streetAddress: json["streetAddress"],
      city: json["city"],
      state: json["state"],
      zipCode: json["zipCode"],
    );
  }
}
