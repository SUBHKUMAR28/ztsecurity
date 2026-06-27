

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:ZTSecurity/app/services/dio_client.dart';
import 'package:ZTSecurity/app/services/retailer_api.dart';
import 'package:ZTSecurity/model/dashboard_response.dart';
// import 'package:ZTSecurity/model/distributor_dashboard_response.dart';





class DistributorDashboardService {
  Future<DashboardResponse?> getDistributorDashboard() async {
    try {
      debugPrint("✅ DASH HIT: ${RetailerAPI.getDashBoard}");
      debugPrint("✅ HEADERS: ${ApiClient.dio.options.headers}");

      final res = await ApiClient.dio.get(RetailerAPI.getDashBoard);

      debugPrint("✅ DASH STATUS: ${res.statusCode}");
      debugPrint("✅ DASH RESPONSE: ${res.data}");

      if (res.data is Map<String, dynamic>) {
        return DashboardResponse.fromJson(res.data as Map<String, dynamic>);
      }

      return null;
    } on DioException catch (e) {
      debugPrint("❌ DASH API ERROR: ${e.response?.statusCode}  ${e.response?.data}");
      debugPrint("\n❌ ========= DISTRIBUTOR DASH ERROR =========");
      debugPrint("❌ TYPE: ${e.type}");
      debugPrint("❌ STATUS: ${e.response?.statusCode}");
      debugPrint("❌ DATA: ${e.response?.data}");
      debugPrint("===========================================\n");

      return null;
    } catch (e) {
      debugPrint("❌ DASH UNKNOWN ERROR: $e");
      return null;
    }
  }
}