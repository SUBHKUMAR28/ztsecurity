// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:ZTSecurity/app/utils/common_bottom_button.dart';
// import 'package:ZTSecurity/modules/distributor/add_retailer/add_retailer_controller.dart';

// class AddRetailerPage extends StatelessWidget {
//   const AddRetailerPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final c = Get.put(AddRetailerController());

//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F8FF),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               /// HEADER
//               Row(
//                 children: [
//                   _circleBack(),
//                   const SizedBox(width: 12),
//                   const Text(
//                     "Add Retailer",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 20),

//               /// FORM CARD
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(18),
//                 ),
//                 child: Column(
//                   children: [
//                     /// IMAGE PICKER
//                     GestureDetector(
//                       // onTap: c.pickImage,
//                       onTap: () => c.showImagePickOptions(context),
//                       child: Obx(() {
//                         return Container(
//                           height: 110,
//                           width: 110,
//                           decoration: BoxDecoration(
//                             color: const Color(0xFFF2F4F8),
//                             shape: BoxShape.circle,
//                             image: c.selectedImage.value != null
//                                 ? DecorationImage(
//                               image:
//                               FileImage(c.selectedImage.value!),
//                               fit: BoxFit.cover,
//                             )
//                                 : null,
//                           ),
//                           child: c.selectedImage.value == null
//                               ? Column(
//                             mainAxisAlignment:
//                             MainAxisAlignment.center,
//                             children: [
//                               SvgPicture.asset(
//                                 "assets/icons/camera.svg",
//                                 width: 30,
//                               ),
//                             ],
//                           )
//                               : null,
//                         );
//                       }),
//                     ),
//                     const SizedBox(height: 6),
//                     const Text(
//                       "Customer + Product Image",
//                       style: TextStyle(fontSize: 11),
//                     ),
//                     const Text(
//                       "Upload photos",
//                       style: TextStyle(
//                         fontSize: 11,
//                         color: Color(0xFF3D5CFF),
//                       ),
//                     ),


//                     const SizedBox(height: 20),

//                     _field("Retailer Name", c.retailerName),
//                     _field("Company Name", c.ownerName),
//                     _field("Retailer Phone Number", c.phone,
//                         keyboard: TextInputType.phone),
//                     _field("Retailer Email ID", c.email,
//                         keyboard: TextInputType.emailAddress),
//                     // _field("Membership Plan Name", c.plan),
//                     _field("State", c.state),
//                     _field("City", c.city),
//                     _field("Full Address", c.address, maxLines: 3),
//                     _field("GST Number", c.gst),

//                     const SizedBox(height: 14),

//                     /// PASSWORD CARD
//                     Container(
//                       padding: const EdgeInsets.all(14),
//                       decoration: BoxDecoration(
//                         color: const Color(0xFFF8FAFF),
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text(
//                             "Create Password",
//                             style: TextStyle(
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           const SizedBox(height: 12),
//                           // _field("Password", c.password,
//                           //     obscure: true),
//                           // _field("Confirm Password",
//                           //     c.confirmPassword,
//                           //     obscure: true),
//                           _field(
//                             "Password",
//                             c.password,
//                             isPassword: true,
//                             visibility: c.isPasswordVisible,
//                           ),

//                           _field(
//                             "Confirm Password",
//                             c.confirmPassword,
//                             isPassword: true,
//                             visibility: c.isConfirmPasswordVisible,
//                           ),
//                         ],
//                       ),
//                     ),

//                     const SizedBox(height: 100),

//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: CommonBottomButtonUpdate(
//         title: "Submit",
//         onTap: () => c.submit(), // ✅ function CALL
//       ),

//     );
//   }

//   Widget _circleBack() {
//     return GestureDetector(
//       onTap: Get.back,
//       child: Container(
//         height: 40,
//         width: 40,
//         decoration: const BoxDecoration(
//           color: Color(0xFFF1F3F7),
//           shape: BoxShape.circle,
//         ),
//         child: const Icon(Icons.arrow_back),
//       ),
//     );
//   }

  
//   Widget _field(
//       String hint,
//       TextEditingController controller, {
//         bool isPassword = false,
//         RxBool? visibility,
//         int maxLines = 1,
//         TextInputType keyboard = TextInputType.text,
//       }) {
//     /// ✅ NORMAL FIELD (NO Obx)
//     if (!isPassword) {
//       return Padding(
//         padding: const EdgeInsets.only(bottom: 12),
//         child: TextField(
//           controller: controller,
//           maxLines: maxLines,
//           keyboardType: keyboard,
//           decoration: _inputDecoration(hint),
//         ),
//       );
//     }

//     /// ✅ PASSWORD FIELD ONLY (WITH Obx)
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Obx(() {
//         return TextField(
//           controller: controller,
//           obscureText: !(visibility!.value),
//           decoration: _inputDecoration(hint).copyWith(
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
//   InputDecoration _inputDecoration(String hint) {
//     return InputDecoration(
//       hintText: hint,
//       filled: true,
//       fillColor: Colors.white,
//       contentPadding:
//       const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: const BorderSide(color: Color(0xFFE3E8F1)),
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: const BorderSide(color: Color(0xFFE3E8F1)),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:ZTSecurity/app/utils/common_bottom_button.dart';
import 'package:ZTSecurity/modules/distributor/add_retailer/add_retailer_controller.dart';

// ── Theme ──────────────────────────────────────────────────────
const _kOrange      = Color(0xFFE85D04);
const _kOrangeLight = Color(0xFFFF7A2F);
const _kBg          = Color(0xFFFFF5EE);
const _kCard        = Colors.white;
const _kNavy        = Color(0xFF0B2A76);
// ──────────────────────────────────────────────────────────────

class AddRetailerPage extends StatelessWidget {
  const AddRetailerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(AddRetailerController());

    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // ── Header ────────────────────────────────────────
              Row(
                children: [
                  _circleBack(),
                  const SizedBox(width: 12),
                  const Text(
                    "Add Retailer",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: _kNavy,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ── Form Card ─────────────────────────────────────
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _kCard,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFFFE0B2), width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: _kOrange.withOpacity(0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // ── Image Picker ───────────────────────────
                    // GestureDetector(
                    //   onTap: () => c.showImagePickOptions(context),
                    //   child: Obx(() {
                    //     return Container(
                    //       height: 35,
                    //       width: 35,
                    //       decoration: BoxDecoration(
                    //         color: const Color(0xFFFFF0E6),
                    //         shape: BoxShape.circle,
                    //         border: Border.all(
                    //             color: const Color(0xFFFFE0B2), width: 2),
                    //         image: c.selectedImage.value != null
                    //             ? DecorationImage(
                    //                 image: FileImage(c.selectedImage.value!),
                    //                 fit: BoxFit.cover,
                    //               )
                    //             : null,
                    //       ),
                    //       child: c.selectedImage.value == null
                    //           ? Column(
                    //               mainAxisAlignment: MainAxisAlignment.center,
                    //               children: [
                    //                 SvgPicture.asset(
                    //                   "assets/icons/camera.svg",
                    //                   width: 0,
                    //                 ),
                    //               ],
                    //             )
                    //           : null,
                    //     );
                    //   }),
                    // ),
                    // const SizedBox(height: 6),
                    // const Text(
                    //   "Customer + Product Image",
                    //   style: TextStyle(fontSize: 11, color: Color(0xFF9E9E9E)),
                    // ),
                    // Text(
                    //   "Upload photos",
                    //   style: TextStyle(fontSize: 11, color: _kOrange),
                    // ),
                    GestureDetector(
  onTap: () => c.showImagePickOptions(context),
  child: Obx(() {
    final hasImage = c.selectedImage.value != null;
    return Row(
      children: [
        // ── Avatar ─────────────────────────────
        Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF0E6),
            shape: BoxShape.circle,
            border: Border.all(
                color: const Color(0xFFFFE0B2), width: 2),
            image: hasImage
                ? DecorationImage(
                    image: FileImage(c.selectedImage.value!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: hasImage
              ? null
              : Center(
                  child: SvgPicture.asset(
                    "assets/icons/camera.svg",
                    width: 22,
                  ),
                ),
        ),

        const SizedBox(width: 12),

        // ── Text ───────────────────────────────
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              hasImage ? "Image Selected" : "Upload Photo",
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2A1500),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              hasImage ? "Tap to change" : "Tap to choose",
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFFE85D04),
              ),
            ),
          ],
        ),
      ],
    );
  }),
),

                    const SizedBox(height: 20),

                    _field("Retailer Name", c.retailerName),
                    _field("Company Name", c.ownerName),
                    _field("Retailer Phone Number", c.phone,
                        keyboard: TextInputType.phone),
                    _field("Retailer Email ID", c.email,
                        keyboard: TextInputType.emailAddress),
                    _field("State", c.state),
                    _field("City", c.city),
                    _field("Full Address", c.address, maxLines: 3),
                    _field("GST Number", c.gst),

                    const SizedBox(height: 14),

                    // ── Password Card ──────────────────────────
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF8F5),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: const Color(0xFFFFE0B2), width: 1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Create Password",
                            style: TextStyle(
                                fontWeight: FontWeight.w600, color: _kNavy),
                          ),
                          const SizedBox(height: 12),
                          _field(
                            "Password",
                            c.password,
                            isPassword: true,
                            visibility: c.isPasswordVisible,
                          ),
                          _field(
                            "Confirm Password",
                            c.confirmPassword,
                            isPassword: true,
                            visibility: c.isConfirmPasswordVisible,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: CommonBottomButtonUpdate(
        title: "Submit",
        onTap: () => c.submit(),
      ),
    );
  }

  // ── Back Button ───────────────────────────────────────────────
  Widget _circleBack() {
    return GestureDetector(
      onTap: Get.back,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: const Color(0xFFFFF0E6),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFFFE0B2)),
        ),
        child: const Icon(Icons.arrow_back, color: _kNavy),
      ),
    );
  }

  // ── Field ─────────────────────────────────────────────────────
  Widget _field(
    String hint,
    TextEditingController controller, {
    bool isPassword = false,
    RxBool? visibility,
    int maxLines = 1,
    TextInputType keyboard = TextInputType.text,
  }) {
    if (!isPassword) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboard,
          decoration: _inputDecoration(hint),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Obx(() {
        return TextField(
          controller: controller,
          obscureText: !(visibility!.value),
          decoration: _inputDecoration(hint).copyWith(
            suffixIcon: IconButton(
              icon: Icon(
                visibility.value ? Icons.visibility : Icons.visibility_off,
                color: _kOrange,
              ),
              onPressed: () => visibility.value = !visibility.value,
            ),
          ),
        );
      }),
    );
  }

  // ── Input Decoration ──────────────────────────────────────────
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
      filled: true,
      fillColor: const Color(0xFFFFFBF8),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFFFE0B2)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFFFE0B2)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _kOrange, width: 1.5),
      ),
    );
  }
}
