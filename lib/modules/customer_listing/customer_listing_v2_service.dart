// import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:ZTSecurity/app/services/dio_client.dart';
import 'package:ZTSecurity/app/services/retailer_api.dart';
import 'package:ZTSecurity/modules/customer_listing/customer_listing_v2_response.dart';


class CustomerListingV2Service {
  
  Future<CustomerListingV2Response?> getCustomers({
    required int page,
    required int limit,
    String? search,
    required String type,
    required int keyType,
  }) async {
    try {
      final query = <String, dynamic>{
        "page": page,
        "limit": limit,
      };

      // Only send type if it's a specific supported status
      final validTypes = ["active", "lock", "remove", "removed", "pending"];
      if (validTypes.contains(type.toLowerCase())) {
        query["type"] = type.toLowerCase();
      }

      // ✅ only add if valid
      if (keyType != 0) {
        query["key_type"] = keyType;
      }

      if (search != null && search.trim().isNotEmpty) {
        query["search"] = search.trim();
      }

      final res = await ApiClient.dio.get(
        RetailerAPI.customersListingV2,
        queryParameters: query,
      );
      debugPrint("🌍 API HIT URL: ${RetailerAPI.customersListingV2}");
      debugPrint("🌍 PARAMS: $query");
      debugPrint("🌍 RESPONSE: ${res.data}");
      debugPrint("✅ CUSTOMER LIST V2 QUERY: $query");

      if (res.data is Map<String, dynamic>) {
        return CustomerListingV2Response.fromJson(
          Map<String, dynamic>.from(res.data),
        );
      }

      return null;
    } catch (e) {
      debugPrint("❌ API ERROR: $e");
      return null;
    }
  }

}