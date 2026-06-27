// import 'package:get/get.dart';
// import 'package:flutter/material.dart';

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:ZTSecurity/app/services/password_service.dart';

// class ChangePasswordController extends GetxController {

//   final currentPassword = TextEditingController();
//   final newPassword = TextEditingController();
//   final confirmPassword = TextEditingController();

//   final isCurrentVisible = false.obs;
//   final isNewVisible = false.obs;
//   final isConfirmVisible = false.obs;

//   RxBool isSaving = false.obs;

//   final _service = PasswordService();

//   Future<void> savePassword() async {

//     final cp = currentPassword.text.trim();
//     final np = newPassword.text.trim();
//     // final cnp = confirmPassword.text.trim();

//     if (cp.isEmpty || np.isEmpty ){
//       Get.snackbar("Error", "All fields are required",
//           snackPosition: SnackPosition.BOTTOM);
//       return;
//     }

//     // if (np != cnp) {
//     //   Get.snackbar("Error", "Passwords do not match",
//     //       snackPosition: SnackPosition.BOTTOM);
//     //   return;
//     // }

//     isSaving.value = true;

//     final resp = await _service.changePassword(
//       currentPassword: cp,
//       newPassword: np,
//     );

//     isSaving.value = false;

//     if (!resp.success) {
//       Get.snackbar("Error", resp.message,
//           snackPosition: SnackPosition.BOTTOM);
//       return;
//     }

//     Get.back();

//     Get.snackbar(
//       "Success",
//       resp.message,
//       snackPosition: SnackPosition.BOTTOM,
//     );

//     currentPassword.clear();
//     newPassword.clear();
//     confirmPassword.clear();
//   }

//   @override
//   void onClose() {
//     currentPassword.dispose();
//     newPassword.dispose();
//     confirmPassword.dispose();
//     super.onClose();
//   }
// }
// class ChangePasswordRetailerController extends GetxController {

//   final String retailerId;

//   ChangePasswordRetailerController(this.retailerId);

//   final currentPassword = TextEditingController();
//   final newPassword = TextEditingController();
//   final confirmPassword = TextEditingController();

//   final isCurrentVisible = false.obs;
//   final isNewVisible = false.obs;
//   final isConfirmVisible = false.obs;

//   RxBool isSaving = false.obs;

//   final _service = PasswordService();

//   Future<void> savePassword() async {
//     print("call here Save password API>>>>>>>>");

//     // final cp = currentPassword.text.trim();
//     final np = newPassword.text.trim();
//     final cnp = confirmPassword.text.trim();

//     if (np.isEmpty || cnp.isEmpty ){
//       Get.snackbar("Error", "All fields are required",
//           snackPosition: SnackPosition.BOTTOM);
//       return;
//     }

//     if (np != cnp) {
//       Get.snackbar("Error", "Passwords do not match",
//           snackPosition: SnackPosition.BOTTOM);
//       return;
//     }

//     isSaving.value = true;
//     print("retailer Id >>>>>>>>>>>>>>>>>>>>>$retailerId");
//     print("newPassword >>>>>>>>>>>>>>>>>>>>>$np");
//     print("confirmPassword >>>>>>>>>>>>>>>>>>>>>$cnp");

//     final resp = await _service.changePasswordRetailer(
//       newPassword: np,
//       confirmPassword: cnp,
//       targetId:retailerId
//     );

//     isSaving.value = false;

//     if (!resp.success) {
//       Get.snackbar("Error", resp.message,
//           snackPosition: SnackPosition.BOTTOM);
//       return;
//     }

//     Get.back();

//     Get.snackbar(
//       "Success",
//       resp.message,
//       snackPosition: SnackPosition.BOTTOM,
//     );

//     currentPassword.clear();
//     newPassword.clear();
//     confirmPassword.clear();
//   }

//   @override
//   void onClose() {
//     currentPassword.dispose();
//     newPassword.dispose();
//     confirmPassword.dispose();
//     super.onClose();
//   }
// }
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:ZTSecurity/app/services/password_service.dart';

class ChangePasswordController extends GetxController {

  final currentPassword = TextEditingController();
  final newPassword = TextEditingController();
  final confirmPassword = TextEditingController();

  final isCurrentVisible = false.obs;
  final isNewVisible = false.obs;
  final isConfirmVisible = false.obs;

  RxBool isSaving = false.obs;
  RxBool passwordsMatch = false.obs;
  RxBool confirmNotEmpty = false.obs; // ✅

  final _service = PasswordService();

  @override
  void onInit() {
    super.onInit();
    newPassword.addListener(_checkMatch);
    confirmPassword.addListener(_checkMatch);
  }

  void _checkMatch() {
    final np = newPassword.text.trim();
    final cp = confirmPassword.text.trim();
    confirmNotEmpty.value = cp.isNotEmpty; // ✅
    passwordsMatch.value = np.isNotEmpty && cp.isNotEmpty && np == cp;
  }

  Future<void> savePassword() async {
    final cp = currentPassword.text.trim();
    final np = newPassword.text.trim();
    final cnp = confirmPassword.text.trim();

    if (cp.isEmpty || np.isEmpty || cnp.isEmpty) {
      Get.snackbar("Error", "All fields are required",
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    if (np != cnp) {
      Get.snackbar("Error", "Passwords do not match",
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isSaving.value = true;

    final resp = await _service.changePassword(
      currentPassword: cp,
      newPassword: np,
    );

    isSaving.value = false;

    if (!resp.success) {
      Get.snackbar("Error", resp.message,
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    Get.back();
    Get.snackbar("Success", resp.message,
        snackPosition: SnackPosition.BOTTOM);

    currentPassword.clear();
    newPassword.clear();
    confirmPassword.clear();
  }

  @override
  void onClose() {
    newPassword.removeListener(_checkMatch);
    confirmPassword.removeListener(_checkMatch);
    currentPassword.dispose();
    newPassword.dispose();
    confirmPassword.dispose();
    super.onClose();
  }
}

// ================================================================

class ChangePasswordRetailerController extends GetxController {

  final String retailerId;
  ChangePasswordRetailerController(this.retailerId);

  final currentPassword = TextEditingController();
  final newPassword = TextEditingController();
  final confirmPassword = TextEditingController();

  final isCurrentVisible = false.obs;
  final isNewVisible = false.obs;
  final isConfirmVisible = false.obs;

  RxBool isSaving = false.obs;
  RxBool passwordsMatch = false.obs;
  RxBool confirmNotEmpty = false.obs; // ✅

  final _service = PasswordService();

  @override
  void onInit() {
    super.onInit();
    newPassword.addListener(_checkMatch);
    confirmPassword.addListener(_checkMatch);
  }

  void _checkMatch() {
    final np = newPassword.text.trim();
    final cp = confirmPassword.text.trim();
    confirmNotEmpty.value = cp.isNotEmpty; // ✅
    passwordsMatch.value = np.isNotEmpty && cp.isNotEmpty && np == cp;
  }

  Future<void> savePassword() async {
    print("call here Save password API>>>>>>>>");

    final np = newPassword.text.trim();
    final cnp = confirmPassword.text.trim();

    if (np.isEmpty || cnp.isEmpty) {
      Get.snackbar("Error", "All fields are required",
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    if (np != cnp) {
      Get.snackbar("Error", "Passwords do not match",
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isSaving.value = true;
    print("retailer Id >>>>>>>>>>>>>>>>>>>>>$retailerId");
    print("newPassword >>>>>>>>>>>>>>>>>>>>>$np");
    print("confirmPassword >>>>>>>>>>>>>>>>>>>>>$cnp");

    final resp = await _service.changePasswordRetailer(
      newPassword: np,
      confirmPassword: cnp,
      targetId: retailerId,
    );

    isSaving.value = false;

    if (!resp.success) {
      Get.snackbar("Error", resp.message,
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    Get.back();
    Get.snackbar("Success", resp.message,
        snackPosition: SnackPosition.BOTTOM);

    currentPassword.clear();
    newPassword.clear();
    confirmPassword.clear();
  }

  @override
  void onClose() {
    newPassword.removeListener(_checkMatch);
    confirmPassword.removeListener(_checkMatch);
    currentPassword.dispose();
    newPassword.dispose();
    confirmPassword.dispose();
    super.onClose();
  }
}