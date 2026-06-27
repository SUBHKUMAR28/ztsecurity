import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
// import 'package:ZTSecurity/app/request/update_retailer_models.dart';
import 'package:ZTSecurity/app/routes/app_routes.dart';
// import 'package:ZTSecurity/app/services/distributor_retailer_details_service.dart';
import 'package:ZTSecurity/model/retailer_details_response.dart';
import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_controller.dart';

import 'package:ZTSecurity/app/services/manage_account_service.dart';



class EditRetailerController extends GetxController {
  final String retailerId;
  final RetailerDetailsData data;

  EditRetailerController({
    required this.retailerId,
    required this.data,
  });

  final isUpdating = false.obs;

  /// CONTROLLERS
  final retailerName = TextEditingController();
  final companyName = TextEditingController();
  final phone = TextEditingController();
  final email = TextEditingController();
  final state = TextEditingController();
  final city = TextEditingController();
  final address = TextEditingController();
  final gst = TextEditingController();

  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  /// IMAGE
  final existingImageUrl = "".obs;
  final Rx<File?> selectedImage = Rx<File?>(null);

  final _picker = ImagePicker();
  final _service = ManageAccountService();
  final RetailerController rc = Get.isRegistered<RetailerController>()
      ? Get.find<RetailerController>()
      : Get.put(RetailerController());

  @override
  void onInit() {
    super.onInit();

    /// ✅ PREFILL
    retailerName.text = data.retailerName;
    companyName.text = data.companyName ?? data.ownerName;
    phone.text = data.mobile;
    email.text = data.email;
    state.text = data.state;
    city.text = data.city ?? "";
    address.text = data.address ?? "";
    gst.text = data.gstNumber ?? "";

    existingImageUrl.value = data.image ?? "";

    /// 🔥 DEBUG PREFILL
    print("🟢 PREFILL DATA:");
    print("ID: $retailerId");
    print("Name: ${data.retailerName}");
    print("Company: ${data.companyName}");
    print("Phone: ${data.mobile}");
    print("Email: ${data.email}");
    print("State: ${data.state}");
    print("City: ${data.city}");
    print("Address: ${data.address}");
    print("GST: ${data.gstNumber}");
    print("Image: ${data.image}");
  }

  Future<void> pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      selectedImage.value = File(picked.path);
      print("📸 PICKED IMAGE: ${picked.path}");
    }
  }

  Future<void> updateRetailer() async {
    if (isUpdating.value) return;

    try {
      isUpdating.value = true;

      /// ✅ CORRECT PAYLOAD (BACKEND MATCH 🔥)
      final payload = <String, dynamic>{
        "id": retailerId, // 🔥 MUST
        "name": retailerName.text.trim(), // 🔥 FIXED
        "company": companyName.text.trim(), // 🔥 FIXED
        "phone": phone.text.trim(),
        "state": state.text.trim(),
      };

      if (city.text.trim().isNotEmpty) {
        payload["city"] = city.text.trim();
      }

      if (address.text.trim().isNotEmpty) {
        payload["address"] = address.text.trim();
      }

      if (gst.text.trim().isNotEmpty) {
        payload["gst"] = gst.text.trim();
      }

      if (password.text.trim().isNotEmpty) {
        payload["password"] = password.text.trim();
      }

      if (confirmPassword.text.trim().isNotEmpty) {
        payload["confirmPassword"] = confirmPassword.text.trim();
      }

      /// 🔥 DEBUG PAYLOAD
      print("🚀 UPDATE API PAYLOAD:");
      payload.forEach((key, value) {
        print("$key : $value");
      });

      if (selectedImage.value != null) {
        print("📸 IMAGE FILE: ${selectedImage.value!.path}");
      }

      final res = await _service.updateProfileMultipart(
        payload: payload,
        imageFile: selectedImage.value,
      );

      /// 🔥 RESPONSE DEBUG
      print("📩 SUCCESS: ${res.success.runtimeType}");
      print("📩 MESSAGE: ${res.message}");
      print("📩 DATA: ${res.data}");

      if (res.success) {
        rc.fetchRetailers();

        print("🟢 SUCCESS BLOCK ENTERED");

        Get.snackbar("Success", res.message);
        // Get.back(result: true);

        /// 🔥 PROPER NAVIGATION FLOW
        Future.delayed(const Duration(seconds: 1), () {
          Get.offAllNamed(AppRoutes.DASH_DISTRIBUTOR);

        });

      } else {
        print("🔴 FAILED BLOCK");
        Get.snackbar("Error", res.message);
      }
    } catch (e) {
      print("❌ FULL ERROR: $e");

      /// 🔥 अगर Dio error है तो body print करो
      if (e.toString().contains("DioException")) {
        print("❌ POSSIBLE BACKEND ERROR RESPONSE");
      }

      Get.snackbar("Error", "Update failed");
    } finally {
      isUpdating.value = false;
    }
  }
}