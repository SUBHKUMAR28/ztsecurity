import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:ZTSecurity/app/services/dio_client.dart';
import 'package:ZTSecurity/app/services/retailer_api.dart';
import 'package:ZTSecurity/model/key_transfer_models.dart';


class DistributorKeyTransferService {
  final dio = ApiClient.dio;

  

  Future<KeyTransferResponse?> creditKeys({
    required int units,required String retailerId,
  }) async {
    final url = "${RetailerAPI.baseUrl}/api/keys/debit";
print("retailer id in credit >>>>>>>>>${retailerId}");
    try {
      final body = {
        "receiverId": retailerId,
        "ownerModel": "Vendor",
        "units": units,

      };

      debugPrint("🚀 ===== CREDIT API HIT =====");
      debugPrint("👉 URL: $url");
      debugPrint("👉 BODY: $body");
      debugPrint("👉 HEADERS: ${dio.options.headers}");

      final res = await dio.post(url, data: body);

      debugPrint("✅ STATUS: ${res.statusCode}");
      debugPrint("✅ RESPONSE: ${res.data}");

      if (res.data is Map) {
        return KeyTransferResponse.fromJson(
          Map<String, dynamic>.from(res.data),
        );
      }
      return null;
    } catch (e) {
      debugPrint("❌ CREDIT ERROR: $e");
      return null;
    }
  }

  /// ================= DEBIT =================
  Future<KeyTransferResponse?> debitKeys({
    required String retailerId, required String receiverId,
    required int units,
  }) async {
    print("retailer Id >>>>>>>>>>>>>${retailerId}");
    print("recever Id >>>>>>>>>>>>>${receiverId}");
    final url = "${RetailerAPI.baseUrl}/api/keys/debit";

    try {
      final body = {
        "owner" : retailerId, //debit
        "receiverId": receiverId,
        "ownerModel": "Vendor",
        "units": units,
      };
      print("${body}");

      debugPrint("🚀 ===== DEBIT API HIT =====");
      debugPrint("👉 URL: $url");
      debugPrint("👉 BODY: $body");
      debugPrint("👉 HEADERS: ${dio.options.headers}");

      final res = await dio.post(url, data: body);

      debugPrint("✅ STATUS: ${res.statusCode}");
      debugPrint("✅ RESPONSE: ${res.data}");

      if (res.data is Map) {
        return KeyTransferResponse.fromJson(
          Map<String, dynamic>.from(res.data),
        );
      }
      return null;
    } catch (e) {
      debugPrint("❌ DEBIT ERROR: $e");
      return null;
    }
  }
}