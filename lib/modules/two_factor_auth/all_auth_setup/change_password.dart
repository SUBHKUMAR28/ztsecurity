// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:ZTSecurity/app/routes/app_routes.dart';
// import 'package:ZTSecurity/app/services/distributor_key_transfer_service.dart';
// import 'package:ZTSecurity/model/key_transfer_models.dart';
// import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_controller.dart';
// import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_details_controller.dart';
// import 'change_password_controller.dart';

// class ChangePasswordDialog {
//   static void show() {
//     final ctrl = Get.put(ChangePasswordController());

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
//                   blurRadius: 20,
//                   offset: const Offset(0, 8),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // ===== HEADER =====
//                 Padding(
//                   padding:
//                   const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const SizedBox(width: 24), // Keep title centered
//                       const Text(
//                         "Change Password",
//                         style: TextStyle(
//                           fontSize: 18,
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

//                 // Divider
//                 Container(
//                   height: 1,
//                   color: Colors.grey.shade300,
//                 ),

//                 const SizedBox(height: 20),

//                 // ===== THREE INPUT FIELDS =====

//                 _inputField(
//                   controller: ctrl.currentPassword,
//                   hint: "Current Password",
//                   visibility: ctrl.isCurrentVisible,
//                 ),

//                 const SizedBox(height: 10),

//                 _inputField(
//                   controller: ctrl.newPassword,
//                   hint: "New Password",
//                   visibility: ctrl.isNewVisible,
//                 ),

//                 // _inputField(
//                 //   controller: ctrl.confirmPassword,
//                 //   hint: "Confirm Password",
//                 //   visibility: ctrl.isConfirmVisible,
//                 // ),
//                 const SizedBox(height: 26),

//                 // ===== SAVE BUTTON =====
//                 Obx(() {
//                   return GestureDetector(
//                     onTap: ctrl.isSaving.value ? null : ctrl.savePassword,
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

//   // ===== INPUT FIELD WIDGET =====
//   static Widget _inputField({
//     required TextEditingController controller,
//     required String hint,
//     required RxBool visibility,
//   }) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 22),
//       padding: const EdgeInsets.symmetric(horizontal: 18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(40),
//         border: Border.all(
//           color: const Color(0xFFE2E2E2),
//           width: 1.3,
//         ),
//       ),
//       child: Obx(() {
//         return TextField(
//           controller: controller,
//           obscureText: !visibility.value,
//           decoration: InputDecoration(
//             hintText: hint,
//             border: InputBorder.none,

//             /// 👁️ EYE ICON
//             suffixIcon: IconButton(
//               icon: Icon(
//                 visibility.value
//                     ? Icons.visibility
//                     : Icons.visibility_off,
//               ),
//               onPressed: () {
//                 visibility.value = !visibility.value;
//               },
//             ),
//           ),
//         );
//       }),
//     );
//   }

// }
// class ChangePasswordDialogForRetailer {
//   static void show(String retailerId) {
//     final ctrl = Get.put(ChangePasswordRetailerController(retailerId));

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
//                   blurRadius: 20,
//                   offset: const Offset(0, 8),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // ===== HEADER =====
//                 Padding(
//                   padding:
//                   const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const SizedBox(width: 24), // Keep title centered
//                       const Text(
//                         "Change Password",
//                         style: TextStyle(
//                           fontSize: 18,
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

//                 // Divider
//                 Container(
//                   height: 1,
//                   color: Colors.grey.shade300,
//                 ),

//                 const SizedBox(height: 20),

               

//                 const SizedBox(height: 10),

//                 _inputField(
//                   controller: ctrl.newPassword,
//                   hint: "New Password",
//                   visibility: ctrl.isNewVisible,
//                 ),
//                 const SizedBox(height: 10),


//                 _inputField(
//                   controller: ctrl.confirmPassword,
//                   hint: "Confirm Password",
//                   visibility: ctrl.isConfirmVisible,
//                 ),
//                 const SizedBox(height: 26),

//                 // ===== SAVE BUTTON =====
//                 Obx(() {
//                   return GestureDetector(
//                     onTap: ctrl.isSaving.value ? null : ctrl.savePassword,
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

//   // ===== INPUT FIELD WIDGET =====
//   static Widget _inputField({
//     required TextEditingController controller,
//     required String hint,
//     required RxBool visibility,
//   }) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 22),
//       padding: const EdgeInsets.symmetric(horizontal: 18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(40),
//         border: Border.all(
//           color: const Color(0xFFE2E2E2),
//           width: 1.3,
//         ),
//       ),
//       child: Obx(() {
//         return TextField(
//           controller: controller,
//           obscureText: !visibility.value,
//           decoration: InputDecoration(
//             hintText: hint,
//             border: InputBorder.none,

//             /// 👁️ EYE ICON
//             suffixIcon: IconButton(
//               icon: Icon(
//                 visibility.value
//                     ? Icons.visibility
//                     : Icons.visibility_off,
//               ),
//               onPressed: () {
//                 visibility.value = !visibility.value;
//               },
//             ),
//           ),
//         );
//       }),
//     );
//   }

// }

// class CreditDebitDialog {
//   static void show(
//       String text,
//       RetailerController controller,
//       RetailerDetailsController detailsC,
//       ) {
//     final isCredit = text.toLowerCase().contains("credit");

//     // ✅ correct controller field use
//     final TextEditingController amountCtrl =
//     isCredit ? controller.creditCtrl : controller.debitCtrl;

//     final _service = DistributorKeyTransferService();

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
//                   blurRadius: 20,
//                   offset: const Offset(0, 8),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // ===== HEADER =====
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const SizedBox(width: 24),
//                       Text(
//                         text,
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black,
//                         ),
//                       ),
//                       GestureDetector(
//                         onTap: () {
//                           if (!controller.isSaving.value) Get.back();
//                         },
//                         child: const Icon(Icons.close, size: 26),
//                       ),
//                     ],
//                   ),
//                 ),

//                 Container(height: 1, color: Colors.grey.shade300),
//                 const SizedBox(height: 20),

//                 // ===== INPUT =====
//                 _inputField(
//                   controller: amountCtrl,
//                   hint: "Enter $text Amount",
//                 ),
//                 const SizedBox(height: 26),

//                 // ===== SAVE BUTTON =====
//                 Obx(() {
//                   final loading = controller.isSaving.value;

//                   return GestureDetector(
                    
//                     onTap: loading
//                         ? null
//                         : () async {
//                       final qty = int.tryParse(amountCtrl.text.trim()) ?? 0;

//                       if (qty <= 0) {
//                         Get.snackbar("Invalid", "Enter valid amount",
//                             snackPosition: SnackPosition.BOTTOM);
//                         return;
//                       }

//                       final retailerId = detailsC.details.value?.retailerId ?? "";
//                       final receiverId = controller.distributorId ?? "";
//                       if (retailerId.isEmpty) {
//                         Get.snackbar("Error", "Retailer not found",
//                             snackPosition: SnackPosition.BOTTOM);
//                         return;
//                       }

//                       controller.isSaving.value = true;

//                       try {
//                         KeyTransferResponse? resp;

//                         /// ✅ CREDIT FLOW
//                         if (isCredit) {
//                           resp = await _service.creditKeys(
//                               units: qty,
//                               retailerId: retailerId,
//                           );
//                         }

//                         /// ✅ DEBIT FLOW
//                         else {
//                           resp = await _service.debitKeys(
//                             retailerId: retailerId,
//                             receiverId: receiverId,
//                             units: qty,
//                           );
//                         }

//                         if (resp == null || resp.success != true) {
//                           Get.snackbar(
//                             "Error",
//                             resp?.message ?? "Operation failed",
//                             snackPosition: SnackPosition.BOTTOM,
//                           );
//                           return;
//                         }

//                         controller.creditCtrl.clear();
//                         controller.debitCtrl.clear();

//                         Get.back();

//                         Get.snackbar(
//                           "Success",
//                           resp.message,
//                           snackPosition: SnackPosition.BOTTOM,
//                         );

//                         await controller.fetchRetailers(); // ✅ refresh balance
//                         Future.delayed(const Duration(seconds: 1), () {
//                           Get.offAllNamed(AppRoutes.DASH_DISTRIBUTOR);

//                         });

//                       } finally {
//                         controller.isSaving.value = false;
//                       }
//                     },
//                     child: Container(
//                       width: Get.width * 0.75,
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       decoration: BoxDecoration(
//                         color: const Color(0xFF3B5AF6),
//                         borderRadius: BorderRadius.circular(40),
//                       ),
//                       child: Center(
//                         child: loading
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

//   static Widget _inputField({
//     required TextEditingController controller,
//     required String hint,
//   }) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 22),
//       padding: const EdgeInsets.symmetric(horizontal: 18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(40),
//         border: Border.all(color: const Color(0xFFE2E2E2), width: 1.3),
//       ),
//       child: TextField(
//         controller: controller,
//         keyboardType: TextInputType.number,
//         obscureText: false,
//         decoration: InputDecoration(
//           hintText: hint,
//           border: InputBorder.none,
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ZTSecurity/app/routes/app_routes.dart';
import 'package:ZTSecurity/app/services/distributor_key_transfer_service.dart';
import 'package:ZTSecurity/model/key_transfer_models.dart';
import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_controller.dart';
import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_details_controller.dart';
import 'change_password_controller.dart';
// ── Global Theme Colors ────────────────────────────────────────────────────
const _kBg       = Color(0xFFFFF7ED);
const _kPrimary  = Color(0xFFFF6F00);
const _kPrimaryL = Color(0xFFFF9800);
const _kCard     = Colors.white;
const _kBorder   = Color(0xFFFFE0B2);
const _kNavy     = Color(0xFF0B2A76);
const _kTextGrey = Color(0xFF9E9E9E);
const _kGreen    = Color(0xFF2E7D32);
const _kRed      = Color(0xFFC63535);
class ChangePasswordDialog {
  static void show() {
    final ctrl = Get.put(ChangePasswordController());

    Get.dialog(
      Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: Get.width * 0.9,
            padding: const EdgeInsets.only(bottom: 22),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3E0),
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
                  // ===== HEADER =====
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 18),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF6F00),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(32),
                        topRight: Radius.circular(32),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(width: 24),
                        const Text(
                          "Change Password",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: const Icon(Icons.close,
                              size: 26, color: Colors.white),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  _inputField(
                    controller: ctrl.currentPassword,
                    hint: "Current Password",
                    visibility: ctrl.isCurrentVisible,
                  ),
                  const SizedBox(height: 12),
                  _inputField(
                    controller: ctrl.newPassword,
                    hint: "New Password",
                    visibility: ctrl.isNewVisible,
                  ),
                  const SizedBox(height: 12),
                  _inputField(
                    controller: ctrl.confirmPassword,
                    hint: "Confirm Password",
                    visibility: ctrl.isConfirmVisible,
                  ),
                  const SizedBox(height: 6),

                  // ✅ FIXED — sirf observable use
                  Obx(() {
                    final showError = ctrl.confirmNotEmpty.value &&
                        !ctrl.passwordsMatch.value;
                    return showError
                        ? const Padding(
                            padding: EdgeInsets.only(
                                left: 24, right: 24, bottom: 4),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "⚠️ Passwords do not match",
                                style: TextStyle(
                                  color: Colors.redAccent,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          )
                        : const SizedBox.shrink();
                  }),

                  const SizedBox(height: 18),

                  Obx(() {
                    final isEnabled = !ctrl.isSaving.value &&
                        ctrl.passwordsMatch.value;
                    return GestureDetector(
                      onTap: isEnabled ? ctrl.savePassword : null,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: Get.width * 0.75,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: isEnabled
                              ? const Color(0xFFFF6F00)
                              : Colors.grey.shade400,
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: isEnabled
                              ? [
                                  BoxShadow(
                                    color: const Color(0xFFFF6F00)
                                        .withOpacity(0.4),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  )
                                ]
                              : [],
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
                              : const Text(
                                  "Save",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 4),
                ],
              ),
            ),
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

  static Widget _inputField({
    required TextEditingController controller,
    required String hint,
    required RxBool visibility,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 22),
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: const Color(0xFFFFCC80), width: 1.3),
      ),
      child: Obx(() {
        return TextField(
          controller: controller,
          obscureText: !visibility.value,
          decoration: InputDecoration(
            hintText: hint,
            border: InputBorder.none,
            suffixIcon: IconButton(
              icon: Icon(
                visibility.value
                    ? Icons.visibility
                    : Icons.visibility_off,
                color: const Color(0xFFFF6F00),
              ),
              onPressed: () => visibility.value = !visibility.value,
            ),
          ),
        );
      }),
    );
  }
}

// ================================================================

class ChangePasswordDialogForRetailer {
  static void show(String retailerId) {
    final ctrl = Get.put(ChangePasswordRetailerController(retailerId));

    Get.dialog(
      Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: Get.width * 0.9,
            padding: const EdgeInsets.only(bottom: 22),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3E0),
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
                  // ===== HEADER =====
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 18),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF6F00),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(32),
                        topRight: Radius.circular(32),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(width: 24),
                        const Text(
                          "Change Password",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: const Icon(Icons.close,
                              size: 26, color: Colors.white),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  _inputField(
                    controller: ctrl.newPassword,
                    hint: "New Password",
                    visibility: ctrl.isNewVisible,
                  ),
                  const SizedBox(height: 12),
                  _inputField(
                    controller: ctrl.confirmPassword,
                    hint: "Confirm Password",
                    visibility: ctrl.isConfirmVisible,
                  ),
                  const SizedBox(height: 6),

                  // ✅ FIXED — sirf observable use
                  Obx(() {
                    final showError = ctrl.confirmNotEmpty.value &&
                        !ctrl.passwordsMatch.value;
                    return showError
                        ? const Padding(
                            padding: EdgeInsets.only(
                                left: 24, right: 24, bottom: 4),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "⚠️ Passwords do not match",
                                style: TextStyle(
                                  color: Colors.redAccent,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          )
                        : const SizedBox.shrink();
                  }),

                  const SizedBox(height: 18),

                  Obx(() {
                    final isEnabled = !ctrl.isSaving.value &&
                        ctrl.passwordsMatch.value;
                    return GestureDetector(
                      onTap: isEnabled ? ctrl.savePassword : null,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: Get.width * 0.75,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: isEnabled
                              ? const Color(0xFFFF6F00)
                              : Colors.grey.shade400,
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: isEnabled
                              ? [
                                  BoxShadow(
                                    color: const Color(0xFFFF6F00)
                                        .withOpacity(0.4),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  )
                                ]
                              : [],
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
                              : const Text(
                                  "Save",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 4),
                ],
              ),
            ),
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

  static Widget _inputField({
    required TextEditingController controller,
    required String hint,
    required RxBool visibility,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 22),
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: const Color(0xFFFFCC80), width: 1.3),
      ),
      child: Obx(() {
        return TextField(
          controller: controller,
          obscureText: !visibility.value,
          decoration: InputDecoration(
            hintText: hint,
            border: InputBorder.none,
            suffixIcon: IconButton(
              icon: Icon(
                visibility.value
                    ? Icons.visibility
                    : Icons.visibility_off,
                color: const Color(0xFFFF6F00),
              ),
              onPressed: () => visibility.value = !visibility.value,
            ),
          ),
        );
      }),
    );
  }
}

// ================================================================

// class CreditDebitDialog {
//   static void show(
//     String text,
//     RetailerController controller,
//     RetailerDetailsController detailsC,
//   ) {
//     final isCredit = text.toLowerCase().contains("credit");
//     final TextEditingController amountCtrl =
//         isCredit ? controller.creditCtrl : controller.debitCtrl;
//     final _service = DistributorKeyTransferService();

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
//                   blurRadius: 20,
//                   offset: const Offset(0, 8),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 20, vertical: 18),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const SizedBox(width: 24),
//                       Text(
//                         text,
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black,
//                         ),
//                       ),
//                       GestureDetector(
//                         onTap: () {
//                           if (!controller.isSaving.value) Get.back();
//                         },
//                         child: const Icon(Icons.close, size: 26),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Container(height: 1, color: Colors.grey.shade300),
//                 const SizedBox(height: 20),
//                 _inputField(
//                     controller: amountCtrl, hint: "Enter $text Amount"),
//                 const SizedBox(height: 26),
//                 Obx(() {
//                   final loading = controller.isSaving.value;
//                   return GestureDetector(
//                     onTap: loading
//                         ? null
//                         : () async {
//                             final qty =
//                                 int.tryParse(amountCtrl.text.trim()) ?? 0;
//                             if (qty <= 0) {
//                               Get.snackbar("Invalid", "Enter valid amount",
//                                   snackPosition: SnackPosition.BOTTOM);
//                               return;
//                             }
//                             final retailerId =
//                                 detailsC.details.value?.retailerId ?? "";
//                             final receiverId =
//                                 controller.distributorId ?? "";
//                             if (retailerId.isEmpty) {
//                               Get.snackbar("Error", "Retailer not found",
//                                   snackPosition: SnackPosition.BOTTOM);
//                               return;
//                             }
//                             controller.isSaving.value = true;
//                             try {
//                               KeyTransferResponse? resp;
//                               if (isCredit) {
//                                 resp = await _service.creditKeys(
//                                   units: qty,
//                                   retailerId: retailerId,
//                                 );
//                               } else {
//                                 resp = await _service.debitKeys(
//                                   retailerId: retailerId,
//                                   receiverId: receiverId,
//                                   units: qty,
//                                 );
//                               }
//                               if (resp == null || resp.success != true) {
//                                 Get.snackbar(
//                                   "Error",
//                                   resp?.message ?? "Operation failed",
//                                   snackPosition: SnackPosition.BOTTOM,
//                                 );
//                                 return;
//                               }
//                               controller.creditCtrl.clear();
//                               controller.debitCtrl.clear();
//                               Get.back();
//                               Get.snackbar("Success", resp.message,
//                                   snackPosition: SnackPosition.BOTTOM);
//                               await controller.fetchRetailers();
//                               Future.delayed(const Duration(seconds: 1),
//                                   () {
//                                 Get.offAllNamed(
//                                     AppRoutes.DASH_DISTRIBUTOR);
//                               });
//                             } finally {
//                               controller.isSaving.value = false;
//                             }
//                           },
//                     child: Container(
//                       width: Get.width * 0.75,
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       decoration: BoxDecoration(
//                         color: const Color(0xFF3B5AF6),
//                         borderRadius: BorderRadius.circular(40),
//                       ),
//                       child: Center(
//                         child: loading
//                             ? const SizedBox(
//                                 height: 22,
//                                 width: 22,
//                                 child: CircularProgressIndicator(
//                                   color: Colors.white,
//                                   strokeWidth: 2,
//                                 ),
//                               )
//                             : const Text(
//                                 "Save",
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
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

//   static Widget _inputField({
//     required TextEditingController controller,
//     required String hint,
//   }) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 22),
//       padding: const EdgeInsets.symmetric(horizontal: 18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(40),
//         border: Border.all(color: const Color(0xFFE2E2E2), width: 1.3),
//       ),
//       child: TextField(
//         controller: controller,
//         keyboardType: TextInputType.number,
//         obscureText: false,
//         decoration: InputDecoration(
//           hintText: hint,
//           border: InputBorder.none,
//         ),
//       ),
//     );
//   }
// }

class CreditDebitDialog {
  static void show(
    String text,
    RetailerController controller,
    RetailerDetailsController detailsC,
  ) {
    final isCredit = text.toLowerCase().contains("credit");
    final TextEditingController amountCtrl =
        isCredit ? controller.creditCtrl : controller.debitCtrl;
    final _service = DistributorKeyTransferService();

    Get.dialog(
      Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: Get.width * 0.9,
            padding: const EdgeInsets.only(bottom: 22),
            decoration: BoxDecoration(
              color: _kCard,                           // ✅ white card
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  color: _kPrimary.withOpacity(0.10),  // ✅ orange shadow
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ── Header ──────────────────────────────────
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 16),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [_kPrimary, _kPrimaryL], // ✅ orange gradient
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 24),
                      Text(
                        text,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,         // ✅ white title
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (!controller.isSaving.value) Get.back();
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.22),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 20,
                            color: Colors.white,       // ✅ white icon
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ── Input Field ──────────────────────────────
                _inputField(
                    controller: amountCtrl, hint: "Enter $text Amount"),

                const SizedBox(height: 26),

                // ── Save Button ──────────────────────────────
                Obx(() {
                  final loading = controller.isSaving.value;
                  return GestureDetector(
                    onTap: loading
                        ? null
                        : () async {
                            final qty =
                                int.tryParse(amountCtrl.text.trim()) ?? 0;
                            if (qty <= 0) {
                              Get.snackbar("Invalid", "Enter valid amount",
                                  snackPosition: SnackPosition.BOTTOM);
                              return;
                            }
                            final retailerId =
                                detailsC.details.value?.retailerId ?? "";
                            final receiverId =
                                controller.distributorId ?? "";
                            if (retailerId.isEmpty) {
                              Get.snackbar("Error", "Retailer not found",
                                  snackPosition: SnackPosition.BOTTOM);
                              return;
                            }
                            controller.isSaving.value = true;
                            try {
                              KeyTransferResponse? resp;
                              if (isCredit) {
                                resp = await _service.creditKeys(
                                  units: qty,
                                  retailerId: retailerId,
                                );
                              } else {
                                resp = await _service.debitKeys(
                                  retailerId: retailerId,
                                  receiverId: receiverId,
                                  units: qty,
                                );
                              }
                              if (resp == null || resp.success != true) {
                                Get.snackbar(
                                  "Error",
                                  resp?.message ?? "Operation failed",
                                  snackPosition: SnackPosition.BOTTOM,
                                );
                                return;
                              }
                              controller.creditCtrl.clear();
                              controller.debitCtrl.clear();
                              Get.back();
                              Get.snackbar("Success", resp.message,
                                  snackPosition: SnackPosition.BOTTOM);
                              await controller.fetchRetailers();
                              Future.delayed(const Duration(seconds: 1), () {
                                Get.offAllNamed(AppRoutes.DASH_DISTRIBUTOR);
                              });
                            } finally {
                              controller.isSaving.value = false;
                            }
                          },
                    child: Container(
                      width: Get.width * 0.75,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: loading
                            ? _kPrimary.withOpacity(0.5) // ✅ faded when loading
                            : _kPrimary,                 // ✅ orange button
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Center(
                        child: loading
                            ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                "Save",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

  // ── Input Field ───────────────────────────────────────────────────────────
  static Widget _inputField({
    required TextEditingController controller,
    required String hint,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 22),
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: _kBg,                                   // ✅ warm orange bg
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: _kBorder, width: 1.3), // ✅ orange border
      ),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        style: const TextStyle(
          color: _kNavy,                               // ✅ navy input text
          fontSize: 14,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: _kTextGrey), // ✅ grey hint
          border: InputBorder.none,
        ),
      ),
    );
  }
}