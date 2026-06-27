

import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:signature/signature.dart';

import 'package:flutter/material.dart';
import 'package:ZTSecurity/app/services/manage_account_service.dart';
import 'package:ZTSecurity/app/services/profile_api_services.dart';
import 'package:ZTSecurity/model/user_profile_model.dart';


class ManageAccountController extends GetxController {
  final company = ''.obs;
  final fullName = ''.obs;
  final userId = ''.obs;
  final email = ''.obs;
  final phone = ''.obs;
  final dob = ''.obs;

  final address = ''.obs;
  final city = ''.obs;
  final gst = ''.obs;
  final aadhaar = ''.obs;

  final state = ''.obs;
  final zipCode = ''.obs;

  final profileImagePath = RxnString();
  final userImageUrl = ''.obs;

  final isLoading = false.obs;
  String get signatureUrl => _originalUser?.signature ?? "";

  final isEditingSignature = false.obs;
  final signatureController = SignatureController(
    penStrokeWidth: 3,
    penColor: const Color(0xFF000000),
    exportBackgroundColor: const Color(0xFFFFFFFF),
  );

  final ImagePicker _picker = ImagePicker();

  final _profileService = ProfileService();
  final _service = ManageAccountService();

  User? _originalUser;

  void startSignatureEdit() {
    isEditingSignature.value = true;
    signatureController.clear();
  }

  void resetSignature() {
    signatureController.clear();
    isEditingSignature.value = true;
  }
  @override
  void onInit() {
    super.onInit();
    fetchProfileAndFill();
  }

  Future<void> fetchProfileAndFill() async {
    final resp = await _profileService.getProfile();

    if (resp?.status != 200 || resp?.data?.user == null) return;

    final user = resp!.data!.user!;
    _originalUser = user;

    company.value = user.companyName ?? '';
    fullName.value = user.displayName;
    email.value = user.email ?? '';
    phone.value = user.phone ?? '';
    userId.value = user.id ?? '';
    print("user Id >>>>>>>>>>${userId.value}");
    city.value = user.city ?? '';
    address.value = user.address ?? '';
    gst.value = user.gst ?? '';
    state.value = user.state ?? '';

    /// 🔥 IMPORTANT
    userImageUrl.value = user.image ?? "";

    debugPrint("🖼️ IMAGE: ${user.image}");
    debugPrint("✍️ SIGNATURE: ${user.signature}");
  }
 

  Future<void> pickProfileImage(ImageSource source) async {
    try {
      final XFile? picked = await _picker.pickImage(source: source);

      if (picked == null) return;

      profileImagePath.value = picked.path;

      debugPrint("📸 Selected Image: ${picked.path}");

    } catch (e) {
      debugPrint('Image pick error: $e');
    }
  }
  /// ---------------- IMAGE UPLOAD ----------------
  Future<void> uploadSelectedProfileImage() async {
    final p = profileImagePath.value;

    if (p == null || p.isEmpty) return;

    final file = File(p);

    if (!file.existsSync()) {
      Get.snackbar(
        "Error",
        "Image file not found",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;

    final resp = await _service.uploadProfileImage(file);

    isLoading.value = false;

    if (!resp.success) {
      Get.snackbar(
        "Error",
        resp.message,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      final data = resp.data;
      final img = (data is Map) ? (data["image"]?.toString() ?? "") : "";

      if (img.isNotEmpty) {
        userImageUrl.value = img;
      }
    } catch (_) {}

    Get.snackbar(
      "Success",
      resp.message,
      snackPosition: SnackPosition.BOTTOM,
    );
  }


  /// ---------------- DOB ----------------
  void setDobFromDate(DateTime d) {
    dob.value = DateFormat('dd/MM/yyyy').format(d);
  }

  Future<void> showDobPicker(context) async {
    DateTime initial = DateTime.now().subtract(const Duration(days: 365 * 18));

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) setDobFromDate(picked);
  }

  /// ---------------- VALIDATION ----------------
  bool validateFields() {
    if (fullName.value.trim().isEmpty) {
      Get.snackbar(
        "Validation",
        "Please enter full name",
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    if (email.value.trim().isEmpty) {
      Get.snackbar(
        "Validation",
        "Please enter email",
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    if (!GetUtils.isEmail(email.value.trim())) {
      Get.snackbar(
        "Validation",
        "Please enter valid email",
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    return true;
  }

  
  Map<String, dynamic> _buildEditPayloadOnlyChanged() {
    final u = _originalUser;

    final payload = <String, dynamic>{};

    payload["id"] = u?.id;

    payload["name"] = fullName.value.trim();
    payload["email"] = email.value.trim();
    payload["phone"] = phone.value.trim();
    payload["company"] = company.value.trim();
    payload["city"] = city.value.trim();
    payload["state"] = state.value.trim();
    payload["address"] = address.value.trim();
    payload["gst"] = gst.value.trim();

    return payload;
  }

  Future<void> updateProfile() async {
    if (!validateFields()) return;

    /// ✅ PAYLOAD
    final payload = _buildEditPayloadOnlyChanged();

    /// ✅ USER ID CHECK
    if (_originalUser?.id == null) {
      debugPrint("❌ USER ID NULL");
      Get.snackbar("Error", "User ID missing");
      return;
    }

    payload["id"] = _originalUser!.id;

    debugPrint("📦 FINAL PAYLOAD: $payload");

    /// ✅ IMAGE FILE
    File? imageFile;
    if (profileImagePath.value != null &&
        profileImagePath.value!.isNotEmpty) {
      imageFile = File(profileImagePath.value!);
      debugPrint("📸 IMAGE PATH: ${imageFile.path}");
    } else {
      debugPrint("⚠️ No image selected");
    }

      final signBytes = await signatureController.toPngBytes();

    /// ✅ LOADING START
    isLoading.value = true;

    try {
      final resp = await _service.updateProfileMultipart(
        payload: payload,
        imageFile: imageFile,
        signatureBytes: signBytes, // 👈 null allowed
      );

      /// 🔥 RESPONSE DEBUG
      debugPrint("📩 SUCCESS: ${resp.success}");
      debugPrint("📩 MESSAGE: ${resp.message}");
      debugPrint("📩 DATA: ${resp.data}");

      if (!resp.success) {
        Get.snackbar("Error", resp.message);
        return;
      }
      /// ✅ INSTANT UI UPDATE (VERY IMPORTANT 🔥)
      if (isEditingSignature.value && signBytes != null) {
        final tempFile = File(
          "${Directory.systemTemp.path}/temp_signature.png",
        );

        await tempFile.writeAsBytes(signBytes);

        /// 👉 instant दिखाने के लिए local preview
        _originalUser = _originalUser?.copyWith(
          signature: tempFile.path,
        );

        debugPrint("⚡ SIGNATURE INSTANT UPDATED");
      }

      /// ✅ RESET EDIT MODE
      isEditingSignature.value = false;

      Get.snackbar("Success", resp.message);

      /// ✅ REFRESH PROFILE
      await fetchProfileAndFill();

    } catch (e) {
      debugPrint("❌ UPDATE ERROR: $e");
      Get.snackbar("Error", "Something went wrong");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    signatureController.dispose();
    super.onClose();
  }
}