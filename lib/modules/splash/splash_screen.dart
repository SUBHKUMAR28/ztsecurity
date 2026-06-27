// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'splash_controller.dart';




// class SplashScreen extends GetView<SplashController> {
//   const SplashScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SizedBox(
//         height: MediaQuery.of(context).size.height,
//         // width: MediaQuery.of(context).size.width,
//         child: Image.asset(
//           "assets/images/splash.png",
//           fit: BoxFit.cover,
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    body: Center(
      child: Obx(() {
        return Transform.scale(
          scale: controller.scale.value,
          child: Transform.rotate(
            angle: controller.rotation.value,
            child: Container(
              width: 150,
              height: 150,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
              ),
              clipBehavior: Clip.hardEdge,
              child: Image.asset(
                "assets/images/logo.png",
                fit: BoxFit.cover,
              ),
            ),
          ),
        );
      }),
    ),
  );
 }
}