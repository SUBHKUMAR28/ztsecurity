

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:ZTSecurity/app/services/dio_client.dart';
// import 'package:ZTSecurity/app/services/snckbar.dart';
// import 'package:ZTSecurity/modules/auth/login/auth_service.dart';
// import '../../../app/routes/app_routes.dart';
// // const bool ONLY_RETAILER_MODE = true; // Set to true to force retailer mode, false for normal behavior
// class LoginController extends GetxController {
//   final email = TextEditingController();
//   final password = TextEditingController();

//   final isObscure = true.obs;
//   final isChecked = false.obs;
//   final isLoading = false.obs;

//   late String role; // "retailer" / "distributor" (lowercase from args)
//   final _authService = AuthService();
//   final _box = GetStorage();

//   @override
//   void onInit() {
//     role = (Get.arguments ?? "retailer").toString().toLowerCase();
//     super.onInit();
//   }

//   String _userTypeFromRole() {
//     // API needs enum: RETAILER / DISTRIBUTOR
//     if (role == "retailer") return "RETAILER";
//     return "DISTRIBUTOR";
//   }

// String _userTypeFromRole() {
//   if (role != "retailer") {
//     throw Exception("Only retailer allowed");
//   }
//   return "RETAILER";
// }
  
//   void login() async {
//     print("========== LOGIN START ==========");

//     if (!isChecked.value) {
//       AppSnack.error("Accept Terms & Conditions");
//       return;
//     }

//     if (email.text.trim().isEmpty || password.text.trim().isEmpty) {
//       AppSnack.error("Email & Password required");
//       return;
//     }

//     isLoading.value = true;

//     final uiRole = (role).toLowerCase();
//     print("🟡 UI ROLE (from screen): $uiRole");

//     final resp = await _authService.login(
//       email: email.text,
//       password: password.text,
//       userType: _userTypeFromRole(),
//     );

//     isLoading.value = false;

//     if (resp == null) {
//       print("❌ RESPONSE NULL");
//       AppSnack.error("Login failed");
//       return;
//     }

//     print("🟢 API STATUS: ${resp.status}");
//     print("🟢 API SUCCESS: ${resp.success}");
//     print("🟢 FULL RESPONSE: ${resp.toJson()}");

//     final ok = (resp.status == 200) || (resp.success == true);
//     if (!ok) {
//       print("❌ LOGIN FAILED: ${resp.message}");
//       AppSnack.error(resp.message ?? "Login failed");
//       return;
//     }

//     // ✅ Save token
//     final token = resp.data?.token;
//     print("🔑 TOKEN: $token");

//     if (token != null && token.isNotEmpty) {
//       await _box.write("token", token);
//       ApiClient.attachToken();
//     }

//     // ✅ Save basic data
//     await _box.write("userId", resp.data?.id);
//     await _box.write("userData", resp.data?.toJson());

//     // ✅ BACKEND role/userType
//     final backendRole =
//     (resp.user?.role ?? "").toString().toLowerCase();
//     final backendUserType =
//     (resp.user?.userType ?? "").toString().toLowerCase();

//     print("🔵 BACKEND ROLE: $backendRole");
//     print("🔵 BACKEND USER TYPE: $backendUserType");

//     // Admin check
//     final isAdmin = backendUserType == "admin" ||
//         backendRole == "admin" ||
//         backendRole == "super_admin";

//     print("🟣 IS ADMIN: $isAdmin");

//     if (isAdmin) {
//       final showRole = resp.user?.role ?? resp.user?.userType ?? "admin";
//       print("✅ LOGIN AS ADMIN: $showRole");

//       AppSnack.success("Logged in as $showRole");
//       return;
//     }

//     // ✅ Role decision
//     String finalRole = uiRole;

//     print("🟡 INITIAL FINAL ROLE (UI): $finalRole");

//     if (backendRole.contains("vendor") ||
//         backendUserType == "retailer") {
//       print("➡️ MATCHED VENDOR -> SET AS RETAILER");
//       finalRole = "retailer";
//     } else if (backendRole.contains("distributor") ||
//         backendUserType == "distributor") {
//       print("➡️ MATCHED DISTRIBUTOR");
//       finalRole = "distributor";
//     }

//     print("🟢 FINAL ROLE DECIDED: $finalRole");

//     // ✅ Save role
//     await _box.write("role", finalRole);

//     // ✅ Navigation
//     if (finalRole == "retailer") {
//       print("🚀 NAVIGATE: RETAILER DASHBOARD");
//       Get.offAllNamed(AppRoutes.DASH_RETAILER);
//     } else if (finalRole == "distributor") {
//       print("🚀 NAVIGATE: DISTRIBUTOR DASHBOARD");
//       Get.offAllNamed(AppRoutes.DASH_DISTRIBUTOR);
//     } else {
//       print("❌ UNKNOWN ROLE: $finalRole");
//       AppSnack.error(
//           "Unknown role: ${resp.user?.role ?? resp.user?.userType ?? finalRole}");
//     }

//     print("========== LOGIN END ==========");
//   }
//   @override
//   void onClose() {
//     email.dispose();
//     password.dispose();
//     super.onClose();
//   }
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ZTSecurity/app/services/dio_client.dart';
import 'package:ZTSecurity/app/services/snckbar.dart';
import 'package:ZTSecurity/modules/auth/login/auth_service.dart';
import 'package:ZTSecurity/modules/distributor/dashboard/distributor_dash_controller.dart';
import 'package:ZTSecurity/modules/retailer/dashboard/retailer_dashboard_controller.dart';
import '../../../app/routes/app_routes.dart';

class LoginController extends GetxController {
  final email = TextEditingController();
  final password = TextEditingController();

  final isObscure = true.obs;
  final isChecked = false.obs;
  final isLoading = false.obs;

  late String role; // "retailer" / "distributor" (lowercase from args)
  final _authService = AuthService();
  final _box = GetStorage();

  @override
  void onInit() {
    role = (Get.arguments ?? "retailer").toString().toLowerCase();
    super.onInit();
  }

  String _userTypeFromRole() {
    // API needs enum: RETAILER / DISTRIBUTOR
    if (role == "retailer") return "RETAILER";
    return "DISTRIBUTOR";
  }


  
  void login() async {
    print("========== LOGIN START ==========");

    if (!isChecked.value) {
      AppSnack.error("Accept Terms & Conditions");
      return;
    }

    if (email.text.trim().isEmpty || password.text.trim().isEmpty) {
      AppSnack.error("Email & Password required");
      return;
    }

    isLoading.value = true;

    final uiRole = (role).toLowerCase();
    print("🟡 UI ROLE (from screen): $uiRole");

    final resp = await _authService.login(
      email: email.text,
      password: password.text,
      userType: _userTypeFromRole(),
    );

    isLoading.value = false;

    if (resp == null) {
      print("❌ RESPONSE NULL");
      AppSnack.error("Login failed");
      return;
    }

    print("🟢 API STATUS: ${resp.status}");
    print("🟢 API SUCCESS: ${resp.success}");
    print("🟢 FULL RESPONSE: ${resp.toJson()}");

    final ok = (resp.status == 200) || (resp.success == true);
    if (!ok) {
      print("❌ LOGIN FAILED: ${resp.message}");
      AppSnack.error(resp.message ?? "Login failed");
      return;
    }

    // ✅ Save token
    final token = resp.data?.token;
    print("🔑 TOKEN: $token");

    if (token != null && token.isNotEmpty) {
      await _box.write("token", token);
      ApiClient.attachToken();
    }

    // ✅ Save basic data
    await _box.write("userId", resp.data?.id);
    await _box.write("userData", resp.data?.toJson());

    // ✅ BACKEND role/userType
    final backendRole =
    (resp.user?.role ?? "").toString().toLowerCase();
    final backendUserType =
    (resp.user?.userType ?? "").toString().toLowerCase();

    print("🔵 BACKEND ROLE: $backendRole");
    print("🔵 BACKEND USER TYPE: $backendUserType");

    // Admin check
    final isAdmin = backendUserType == "admin" ||
        backendRole == "admin" ||
        backendRole == "super_admin";

    print("🟣 IS ADMIN: $isAdmin");

    if (isAdmin) {
      final showRole = resp.user?.role ?? resp.user?.userType ?? "admin";
      print("✅ LOGIN AS ADMIN: $showRole");

      AppSnack.success("Logged in as $showRole");
      return;
    }

    // ✅ Role decision
    String finalRole = uiRole;

    print("🟡 INITIAL FINAL ROLE (UI): $finalRole");

    if (backendRole.contains("vendor") ||
        backendUserType == "retailer") {
      print("➡️ MATCHED VENDOR -> SET AS RETAILER");
      finalRole = "retailer";
    } else if (backendRole.contains("distributor") ||
        backendUserType == "distributor") {
      print("➡️ MATCHED DISTRIBUTOR");
      finalRole = "distributor";
    }

    print("🟢 FINAL ROLE DECIDED: $finalRole");

    // ✅ Save role
    await _box.write("role", finalRole);
    ApiClient.attachToken();

    if (Get.isRegistered<RetailerDashboardController>()) {
      Get.delete<RetailerDashboardController>(force: true);
    }
    if (Get.isRegistered<DistributorDashController>()) {
      Get.delete<DistributorDashController>(force: true);
    }

    // ✅ Navigation
    if (finalRole == "retailer") {
      print("🚀 NAVIGATE: RETAILER DASHBOARD");
      Get.offAllNamed(AppRoutes.DASH_RETAILER);
    } else if (finalRole == "distributor") {
      print("🚀 NAVIGATE: DISTRIBUTOR DASHBOARD");
      Get.offAllNamed(AppRoutes.DASH_DISTRIBUTOR);
    } else {
      print("❌ UNKNOWN ROLE: $finalRole");
      AppSnack.error(
          "Unknown role: ${resp.user?.role ?? resp.user?.userType ?? finalRole}");
    }

    print("========== LOGIN END ==========");
  }
  @override
  void onClose() {
    email.dispose();
    password.dispose();
    super.onClose();
  }
}
