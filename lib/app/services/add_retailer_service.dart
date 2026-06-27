// ✅ services/distributor_add_retailer_service.dart
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:ZTSecurity/app/services/dio_client.dart';
import 'package:ZTSecurity/app/services/retailer_api.dart';
import 'package:ZTSecurity/model/add_retailer_models.dart';


class DistributorAddRetailerService {
  Future<AddRetailerResponse?> addRetailer({
    required AddRetailerRequest request,
    File? imageFile,
  }) async {
    try {
      final formData = FormData();

      // ✅ Add all fields
      request.toJson().forEach((key, value) {
        formData.fields.add(MapEntry(key, value.toString()));
      });

      // ✅ IMAGE KEY FIX (IMPORTANT)
      if (imageFile != null) {
        formData.files.add(
          MapEntry(
            "profileImage", // 🔥 THIS MUST MATCH POSTMAN
            await MultipartFile.fromFile(
              imageFile.path,
              filename: imageFile.path.split('/').last,
            ),
          ),
        );
      }

      final res = await ApiClient.dio.post(
        RetailerAPI.addRetailer,
        data: formData,
        options: Options(contentType: "multipart/form-data"),
      );

      if (res.data != null) {
        return AddRetailerResponse.fromJson(res.data);
      }

      return null;
    } on DioException catch (e) {
      debugPrint("❌ ERROR: ${e.response?.data}");
      return null;
    }
  }
}