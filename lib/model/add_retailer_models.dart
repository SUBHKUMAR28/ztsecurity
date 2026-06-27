

class AddRetailerResponse {
  final bool success;
  final String message;
  final String? token;
  final UserData? user;

  AddRetailerResponse({
    required this.success,
    required this.message,
    this.token,
    this.user,
  });

  factory AddRetailerResponse.fromJson(Map<String, dynamic> json) {
    return AddRetailerResponse(
      success: json["success"] ?? false,
      message: json["message"] ?? "",
      token: json["token"],
      user: json["user"] != null ? UserData.fromJson(json["user"]) : null,
    );
  }
}

class UserData {
  final String id;
  final String email;
  final String name;
  final String type;
  final String company;

  UserData({
    required this.id,
    required this.email,
    required this.name,
    required this.type,
    required this.company,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json["_id"] ?? "",
      email: json["email"] ?? "",
      name: json["name"] ?? "",
      type: json["type"] ?? "",
      company: json["company"] ?? "",
    );
  }
}


class AddRetailerRequest {
  final String email;
  final String password;
  final String name;
  final String phone;
  final String company;
  final String city;
  final String state;
  final String address;
  final String gst;
  final String parent;
  final String type;

  AddRetailerRequest({
    required this.email,
    required this.password,
    required this.name,
    required this.phone,
    required this.company,
    required this.city,
    required this.state,
    required this.address,
    required this.gst,
    required this.parent,
    this.type = "vendor",
  });

  Map<String, dynamic> toJson() => {
    "email": email,
    "password": password,
    "name": name,
    "phone": phone,
    "company": company,
    "city": city,
    "state": state,
    "address": address,
    "gst": gst,
    "parent": parent,
    "type": type,
  };
}
/* ------------ helpers ------------ */
int _toInt(dynamic v) => v == null ? 0 : (v is int ? v : int.tryParse("$v") ?? 0);

bool _toBool(dynamic v) {
  if (v is bool) return v;
  final s = (v ?? "").toString().toLowerCase();
  return s == "true" || s == "1" || s == "yes";
}

Map<String, dynamic> _asMap(dynamic v) {
  if (v is Map<String, dynamic>) return v;
  if (v is Map) return Map<String, dynamic>.from(v);
  return <String, dynamic>{};
}

DateTime? _toDate(dynamic v) {
  final s = (v ?? "").toString();
  if (s.isEmpty) return null;
  return DateTime.tryParse(s);
}
