
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:ZTSecurity/app/services/dio_client.dart';
import 'package:ZTSecurity/app/services/retailer_api.dart';
import 'package:ZTSecurity/model/dashboard_response.dart';

class RetailerDashboardService {
  Future<DashboardResponse?> getRetailerDashboard() async {
    try {
      debugPrint("✅ RETAILER DASH HIT: ${RetailerAPI.getDashBoard}");
      debugPrint("✅ HEADERS: ${ApiClient.dio.options.headers}");

      final res = await ApiClient.dio.get(RetailerAPI.getDashBoard);

      debugPrint("✅ STATUS: ${res.statusCode}");
      debugPrint("✅ RESPONSE: ${res.data}");

      if (res.data is Map<String, dynamic>) {
        return DashboardResponse.fromJson(res.data);
      }

      return null;

    } on DioException catch (e) {
      debugPrint("❌ API ERROR TYPE: ${e.type}");
      debugPrint("❌ STATUS: ${e.response?.statusCode}");
      debugPrint("❌ DATA: ${e.response?.data}");

      /// ❌ rethrow मत करो (crash avoid)
      return null;

    } catch (e) {
      debugPrint("❌ UNKNOWN ERROR: $e");
      return null;
    }
  }
}