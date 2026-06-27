
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:ZTSecurity/app/services/dio_client.dart';
import 'package:ZTSecurity/app/services/retailer_api.dart';
import 'package:ZTSecurity/model/distributor_retailers_response.dart';
import 'package:ZTSecurity/model/toggle_status_response.dart';




class DistributorRetailersService {
  final dio = ApiClient.dio;


  Future<List<DistributorRetailerItem>> getVendors({
    required String type, // distributor / sub_distributor
    String? status, // active / deactive
    int page = 1,
    int limit = 20,
  }) async {
    try {
      String url =
          "${RetailerAPI.baseUrl}/api/v1/auth/vendor/all?type=$type&page=$page&limit=$limit";

      if (status != null) {
        url += "&status=$status";
      }

      debugPrint("🟢 VENDOR API HIT: $url");

      final res = await dio.get(url);

      if (res.data == null || res.data["success"] != true) {
        debugPrint("❌ VENDOR API FAILED");
        return [];
      }

      final List list = res.data["data"] ?? [];

      debugPrint("📊 $type $status COUNT: ${list.length}");

      return list
          .map((e) => DistributorRetailerItem.fromJson(e))
          .toList();
    } catch (e) {
      debugPrint("❌ VENDOR API ERROR: $e");
      return [];
    }
  }
  /// ✅ TOTAL RETAILERS (NEW API)
  Future<List<DistributorRetailerItem>> getAllRetailers({
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final url =
          "${RetailerAPI.baseUrl}/api/v1/auth/vendor/all?page=$page&limit=$limit";

      debugPrint("🟢 TOTAL API HIT: $url");

      final res = await dio.get(url);

      debugPrint("✅ STATUS: ${res.statusCode}");

      if (res.data == null || res.data["success"] != true) {
        debugPrint("❌ TOTAL API FAILED");
        return [];
      }

      final List list = res.data["data"] ?? [];

      debugPrint("📊 TOTAL PAGE $page COUNT: ${list.length}");

      return list
          .map((e) => DistributorRetailerItem.fromJson(e))
          .toList();
    } catch (e) {
      debugPrint("❌ TOTAL API ERROR: $e");
      return [];
    }
  }
  /// ✅ ACTIVE RETAILERS
  Future<List<DistributorRetailerItem>> getActiveRetailersNew({
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final url =
          "${RetailerAPI.baseUrl}/api/v1/auth/vendor/all?status=active&page=$page&limit=$limit";

      debugPrint("🟢 ACTIVE API HIT: $url");

      final res = await dio.get(url);

      debugPrint("✅ STATUS: ${res.statusCode}");

      if (res.data == null || res.data["success"] != true) {
        debugPrint("❌ ACTIVE API FAILED");
        return [];
      }

      final List list = res.data["data"] ?? [];

      debugPrint("📊 ACTIVE PAGE $page COUNT: ${list.length}");

      return list
          .map((e) => DistributorRetailerItem.fromJson(e))
          .toList();
    } catch (e) {
      debugPrint("❌ ACTIVE API ERROR: $e");
      return [];
    }
  }


  Future<List<DistributorRetailerItem>> getAllTodayRetailers({
    int page = 1,
    int limit = 20,
    bool todayOnly = false, // 🔥 NEW FLAG
  }) async {
    try {
      final url =
          "${RetailerAPI.baseUrl}/api/v1/auth/vendor/all?page=$page&limit=$limit";

      debugPrint("🟢 TOTAL API HIT: $url");

      final res = await dio.get(url);

      debugPrint("✅ STATUS: ${res.statusCode}");

      if (res.data == null || res.data["success"] != true) {
        debugPrint("❌ TOTAL API FAILED");
        return [];
      }

      final List list = res.data["data"] ?? [];

      debugPrint("📊 TOTAL PAGE $page RAW COUNT: ${list.length}");

      List<DistributorRetailerItem> mapped = list
          .map((e) => DistributorRetailerItem.fromJson(e))
          .toList();

      /// 🔥 TODAY FILTER (ONLY WHEN REQUIRED)
      if (todayOnly) {
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);

        mapped = mapped.where((e) {
          if (e.createdAt.isEmpty) {
            debugPrint("❌ EMPTY DATE => ${e.retailerName}");
            return false;
          }

          DateTime? created;

          try {
            created = DateTime.parse(e.createdAt).toLocal();
          } catch (err) {
            debugPrint("❌ DATE PARSE ERROR => ${e.createdAt}");
            return false;
          }

          final createdDate =
          DateTime(created.year, created.month, created.day);

          final isToday = createdDate == today;

          debugPrint(
              "🧪 TODAY CHECK => ${e.retailerName} | $createdDate == $today => $isToday");

          return isToday;
        }).toList();

        debugPrint("📅 TODAY FILTER COUNT: ${mapped.length}");
      }

      return mapped;
    } catch (e) {
      debugPrint("❌ TOTAL API ERROR: $e");
      return [];
    }
  }
  /// ✅ TODAY (NO CHANGE)
  Future<List<DistributorRetailerItem>> getRetailersFromHierarchy(String id) async {
    try {
      debugPrint("📤 API HIT: /hierarchy");

      final res = await dio.get(
        "${RetailerAPI.baseUrl}/api/v1/auth/vendor/hierarchy",
        queryParameters: {"id": id},
      );

      if (res.data == null || res.data["success"] != true) {
        return [];
      }

      final root = res.data["hierarchy"];

      final List list = _extractVendors(root);

      debugPrint("📊 HIERARCHY COUNT: ${list.length}");

      return list
          .map((e) => DistributorRetailerItem.fromJson(e))
          .toList();
    } catch (e) {
      debugPrint("❌ HIERARCHY ERROR: $e");
      return [];
    }
  }

  /// 🔁 RECURSIVE
  List<Map<String, dynamic>> _extractVendors(Map<String, dynamic> node) {
    List<Map<String, dynamic>> vendors = [];

    if (node["type"] == "vendor") {
      vendors.add(node);
    }

    if (node["children"] != null) {
      for (var child in node["children"]) {
        vendors.addAll(_extractVendors(Map<String, dynamic>.from(child)));
      }
    }

    return vendors;
  }

  // /// ✅ TOGGLE STATUS — using update endpoint (toggle endpoint doesn't exist on server)
  // Future<ToggleStatusResponse?> toggleRetailerStatus(String retailerId, bool newValue) async {

  //   // ✅ Guard: retailerId must not be empty
  //   if (retailerId.trim().isEmpty) {
  //     debugPrint("❌ TOGGLE: retailerId is EMPTY — cannot call API");
  //     return ToggleStatusResponse(
  //       success: false,
  //       message: "Retailer ID missing",
  //       isActive: !newValue,
  //     );
  //   }

  //   // ✅ Try: PUT /api/v1/auth/vendor/update  (ID in body, not in URL)
  //   final url = RetailerAPI.updateProfile; // "$baseUrl/api/v1/auth/vendor/update"

  //   debugPrint("🔄 TOGGLE FULL URL: $url");
  //   debugPrint("🔄 TOGGLE retailerId: [$retailerId]");
  //   debugPrint("🔄 TOGGLE isActive: $newValue");

  //   try {
  //     final res = await dio.put(
  //       url,
  //       data: {
  //         "id": retailerId,       // ID in body
  //         "isActive": newValue,
  //       },
  //     );

  //     debugPrint("🔄 TOGGLE STATUS: ${res.statusCode}");
  //     debugPrint("🔄 TOGGLE RESPONSE: ${res.data}");

  //     // ✅ Parse Map directly
  //     if (res.data is Map<String, dynamic>) {
  //       final data = res.data as Map<String, dynamic>;
  //       final success = data["success"] == true;
  //       final message = data["message"]?.toString() ?? "";

  //       // ✅ Response structure: data.vendor.isActive  (or data.isActive)
  //       bool? actualIsActive;

  //       final inner = data["data"];
  //       if (inner is Map) {
  //         // Level 1: data.isActive
  //         if (inner["isActive"] != null) {
  //           actualIsActive = inner["isActive"] == true;
  //         }
  //         // Level 2: data.vendor.isActive  ← THIS IS THE ACTUAL STRUCTURE
  //         final vendor = inner["vendor"];
  //         if (vendor is Map && vendor["isActive"] != null) {
  //           actualIsActive = vendor["isActive"] == true;
  //         }
  //         // Level 2 alt: data.status = "active"/"inactive"
  //         if (actualIsActive == null && inner["status"] != null) {
  //           final s = inner["status"].toString().toLowerCase();
  //           actualIsActive = s == "active";
  //         }
  //       }

  //       debugPrint("🔄 SERVER isActive: $actualIsActive | requested: $newValue");

  //       // ✅ Check if server actually updated the value
  //       if (actualIsActive != null && actualIsActive != newValue) {
  //         // Server returned different value → update wasn't applied for isActive
  //         debugPrint("⚠️ Server did not apply isActive change. Returning actual value.");
  //         return ToggleStatusResponse(
  //           success: false,
  //           message: "Status update not supported by this endpoint",
  //           isActive: actualIsActive,
  //         );
  //       }

  //       return ToggleStatusResponse(
  //         success: success,
  //         message: message,
  //         isActive: actualIsActive ?? newValue,
  //       );
  //     }

  //     // ✅ String response → jsonDecode
  //     if (res.data is String) {
  //       final raw = res.data as String;
  //       if (!raw.trimLeft().startsWith('<')) {
  //         try {
  //           final decoded = jsonDecode(raw) as Map<String, dynamic>;
  //           final success = decoded["success"] == true;
  //           return ToggleStatusResponse(
  //             success: success,
  //             message: decoded["message"]?.toString() ?? "",
  //             isActive: newValue,
  //           );
  //         } catch (_) {}
  //       }
  //     }

  //     // ✅ Fallback: if status 200, treat as success
  //     if (res.statusCode == 200 || res.statusCode == 201) {
  //       debugPrint("✅ TOGGLE: status ${res.statusCode} → treating as success");
  //       return ToggleStatusResponse(
  //         success: true,
  //         message: newValue ? "Activated successfully" : "Deactivated successfully",
  //         isActive: newValue,
  //       );
  //     }

  //     debugPrint("❌ TOGGLE: unhandled response → status=${res.statusCode}, type=${res.data.runtimeType}");
  //     return ToggleStatusResponse(
  //       success: false,
  //       message: "Failed to update status (${res.statusCode})",
  //       isActive: !newValue,
  //     );

  //   } on DioException catch (e) {
  //     debugPrint("❌ TOGGLE DioException → status: ${e.response?.statusCode}, data: ${e.response?.data}");

  //     final errorData = e.response?.data;
  //     String errorMsg = "Server error: ${e.response?.statusCode ?? e.message}";

  //     if (errorData is Map<String, dynamic>) {
  //       errorMsg = errorData["message"]?.toString() ?? errorMsg;
  //     }

  //     return ToggleStatusResponse(
  //       success: false,
  //       message: errorMsg,
  //       isActive: !newValue,
  //     );

  //   } catch (e) {
  //     debugPrint("❌ TOGGLE UNKNOWN ERROR: $e");
  //     return ToggleStatusResponse(
  //       success: false,
  //       message: "Unknown error: $e",
  //       isActive: !newValue,
  //     );
  //   }
  // }
  Future<ToggleStatusResponse?> toggleRetailerStatus(String retailerId, bool newValue) async {
    try {
      final url = RetailerAPI.toggleRetailerStatus();

      final res = await dio.put(
        url,
        data: {
          "id": retailerId,
          "reason": newValue ? "Activated" : "Deactivated",
        },
      );

      if (res.data is Map<String, dynamic>) {
        return ToggleStatusResponse.fromJson(res.data);
      }
      return null;
    } catch (e) {
      debugPrint("❌ TOGGLE ERROR: $e");
      return null;
    }
  }
}