
import 'package:flutter/foundation.dart';

class ToggleStatusResponse {
  final bool success;
  final String message;
  final bool isActive;

  ToggleStatusResponse({
    required this.success,
    required this.message,
    required this.isActive,
  });

  factory ToggleStatusResponse.fromJson(Map<String, dynamic> json) {
    debugPrint("🔄 TOGGLE PARSE: $json");

    final bool success = json["success"] == true;
    final String message = json["message"]?.toString() ?? "";

    // ✅ Handle multiple response structures:
    // 1. { success, data: { isActive: bool } }
    // 2. { success, data: { status: "active"/"inactive" } }
    // 3. { success, isActive: bool }  (flat)
    bool isActive = false;

    final data = json["data"];
    if (data is Map) {
      if (data["isActive"] != null) {
        isActive = data["isActive"] == true;
      } else if (data["status"] != null) {
        final s = data["status"].toString().toLowerCase();
        isActive = s == "active" || s == "1" || s == "true";
      }
    } else if (json["isActive"] != null) {
      // flat structure
      isActive = json["isActive"] == true;
    }

    debugPrint("🔄 TOGGLE RESULT → success=$success, isActive=$isActive, msg=$message");

    return ToggleStatusResponse(
      success: success,
      message: message,
      isActive: isActive,
    );
  }
}