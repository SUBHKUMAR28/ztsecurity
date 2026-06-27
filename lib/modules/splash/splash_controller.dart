
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:ZTSecurity/app/services/dio_client.dart';
// import 'package:ZTSecurity/app/services/mpin.service.dart';
// import '../../app/routes/app_routes.dart';

// class SplashController extends GetxController {
//   final box = GetStorage();

//   @override
//   void onInit() {
//     super.onInit();
//     _checkSession();
//   }

//   void _checkSession() async {
//     await Future.delayed(const Duration(seconds: 2));

//     final token = box.read("token")?.toString();
//     final roleRaw = box.read("role")?.toString();
//     final role = roleRaw?.toLowerCase().trim();

//     final mpinService = MpinService();

//     /// ❌ No login
//     if (token == null || token.isEmpty) {
//       Get.offAllNamed(AppRoutes.LOGIN);
//       return;
//     }

//     /// ✅ attach token
//     ApiClient.attachToken();

//     /// 🔐 MPIN CHECK
//     final hasPin = await mpinService.hasPin();

//     if (hasPin) {
//       /// 👉 PASS ROLE
//       Get.offAllNamed(
//         AppRoutes.ENTER_MPIN,
//         arguments: {"role": role},
//       );
//     } else {
//       /// 👉 PASS ROLE
//       Get.offAllNamed(
//         AppRoutes.CREATE_MPIN,
//         arguments: {"role": role},
//       );
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ZTSecurity/app/services/dio_client.dart';
import 'package:ZTSecurity/app/services/mpin.service.dart';
import '../../app/routes/app_routes.dart';

class SplashController extends GetxController
    with GetSingleTickerProviderStateMixin {

  final box = GetStorage();

  late AnimationController _animationController;

  var rotation = 0.0.obs;
  var scale = 1.0.obs;

  @override
  void onInit() {
    super.onInit();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    /// Rotation Animation
    final rotateAnim = Tween<double>(begin: 0, end: 6.28) // 360 degree
        .animate(_animationController);

    /// Scale Animation (Zoom Out)
    final scaleAnim = Tween<double>(begin: 1.5, end: 0.8)
        .animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _animationController.addListener(() {
      rotation.value = rotateAnim.value;
      scale.value = scaleAnim.value;
    });

    _animationController.forward();

    /// Animation complete hone ke baad navigation
    Future.delayed(const Duration(seconds: 2), () {
      _checkSession();
    });
  }

  void _checkSession() async {
    final token = box.read("token")?.toString();
    final roleRaw = box.read("role")?.toString();
    final role = roleRaw?.toLowerCase().trim();

    final mpinService = MpinService();

    if (token == null || token.isEmpty) {
      Get.offAllNamed(AppRoutes.LOGIN);
      return;
    }

    ApiClient.attachToken();

    final hasPin = await mpinService.hasPin();

    if (hasPin) {
      Get.offAllNamed(
        AppRoutes.ENTER_MPIN,
        arguments: {"role": role},
      );
    } else {
      Get.offAllNamed(
        AppRoutes.CREATE_MPIN,
        arguments: {"role": role},
      );
    }
  }

  @override
  void onClose() {
    _animationController.dispose();
    super.onClose();
  }
}