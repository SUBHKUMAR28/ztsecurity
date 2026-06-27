// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:ZTSecurity/account/frp_email_controller.dart';

// class FrpEmailDialog {
//   static void show() {
//     final ctrl = Get.put(FrpEmailController());

//     Get.dialog(
//       Center(
//         child: Material(
//           color: Colors.transparent,
//           child: Container(
//             width: Get.width * 0.9,
//             padding: const EdgeInsets.only(bottom: 22),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(32),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.12),
//                   blurRadius: 18,
//                   offset: const Offset(0, 6),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // ======= TITLE BAR =======
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 20, vertical: 18),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const SizedBox(width: 24), // balance
//                       const Text(
//                         "Custom FRP Email",
//                         style: TextStyle(
//                           fontSize: 17,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black,
//                         ),
//                       ),
//                       GestureDetector(
//                         onTap: () => Get.back(),
//                         child: const Icon(Icons.close, size: 26),
//                       ),
//                     ],
//                   ),
//                 ),

//                 // Divider line
//                 Container(
//                   height: 1,
//                   color: Colors.grey.shade300,
//                 ),

//                 const SizedBox(height: 20),

//                 // ======= INPUT FIELD =======
//                 Container(
//                   margin: const EdgeInsets.symmetric(horizontal: 22),
//                   padding: const EdgeInsets.symmetric(horizontal: 18),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(40),
//                     border: Border.all(
//                       color: const Color(0xFFE2E2E2),
//                       width: 1.3,
//                     ),
//                   ),
//                   child: TextField(
//                     controller: ctrl.emailController,
//                     keyboardType: TextInputType.emailAddress,
//                     decoration: const InputDecoration(
//                       hintText: "Enter email here",
//                       border: InputBorder.none,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 15),


//                 const SizedBox(height: 28),

//                 // ======= SAVE BUTTON =======
//                 Obx(() {
//                   return GestureDetector(
//                     onTap: ctrl.isSaving.value ? null : ctrl.saveEmail,
//                     child: Container(
//                       width: Get.width * 0.75,
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       decoration: BoxDecoration(
//                         color: const Color(0xFF3B5AF6),
//                         borderRadius: BorderRadius.circular(40),
//                       ),
//                       child: Center(
//                         child: ctrl.isSaving.value
//                             ? const SizedBox(
//                           height: 22,
//                           width: 22,
//                           child: CircularProgressIndicator(
//                             color: Colors.white,
//                             strokeWidth: 2,
//                           ),
//                         )
//                             : const Text(
//                           "Save",
//                           style: TextStyle(
//                             fontSize: 16,
//                             color: Colors.white,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   );
//                 }),
//               ],
//             ),
//           ),
//         ),
//       ),
//       barrierDismissible: true,
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ZTSecurity/account/frp_email_controller.dart';

class FrpEmailDialog {
  static void show() {
    final ctrl = Get.put(FrpEmailController());

    Get.dialog(
      Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: Get.width * 0.9,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3E0), // 🔥 Light Bhagwa Background
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  // ======= HEADER =======
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 18),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF6F00), // 🔥 Bhagwa Header
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(32),
                        topRight: Radius.circular(32),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(width: 26),
                        const Text(
                          "Custom FRP Email",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.22),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.close,
                                size: 17, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ======= ICON + SUBTITLE =======
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE0B2),
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0xFFFF6F00), width: 1.5),
                    ),
                    child: const Icon(Icons.email_outlined,
                        color: Color(0xFFFF6F00), size: 26),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Enter your FRP email address",
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFFAA6030),
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ======= INPUT FIELD =======
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 22),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(
                        color: const Color(0xFFFFCC80), // 🔥 Bhagwa border
                        width: 1.3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFF6F00).withOpacity(0.07),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.alternate_email,
                            color: Color(0xFFFF6F00), size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: ctrl.emailController,
                            keyboardType: TextInputType.emailAddress,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF2A1500),
                            ),
                            decoration: const InputDecoration(
                              hintText: "Enter email here",
                              hintStyle: TextStyle(
                                color: Color(0xFFC0A090),
                                fontSize: 13,
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // ======= SAVE BUTTON =======
                  Obx(() {
                    return GestureDetector(
                      onTap:
                          ctrl.isSaving.value ? null : ctrl.saveEmail,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        width: Get.width * 0.75,
                        padding:
                            const EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                          color: ctrl.isSaving.value
                              ? Colors.grey.shade400
                              : const Color(0xFFFF6F00), // 🔥 Bhagwa Button
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: ctrl.isSaving.value
                              ? []
                              : [
                                  BoxShadow(
                                    color: const Color(0xFFFF6F00)
                                        .withOpacity(0.35),
                                    blurRadius: 12,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                        ),
                        child: Center(
                          child: ctrl.isSaving.value
                              ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.check_circle_outline,
                                        color: Colors.white, size: 18),
                                    SizedBox(width: 8),
                                    Text(
                                      "Save",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 22),
                ],
              ),
            ),
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }
}