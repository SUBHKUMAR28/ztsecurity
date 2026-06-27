// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:ZTSecurity/app/utils/common_bottom_button.dart';

// import '../add_retailer/add_retailer_controller.dart';




// import 'package:ZTSecurity/model/retailer_details_response.dart';
// import 'edit_retailer_controller.dart';

// class EditRetailerPage extends StatefulWidget {
//   final String retailerId;
//   final RetailerDetailsData data;

//   const EditRetailerPage({
//     super.key,
//     required this.retailerId,
//     required this.data,
//   });

//   @override
//   State<EditRetailerPage> createState() => _EditRetailerPageState();
// }

// class _EditRetailerPageState extends State<EditRetailerPage> {
//   @override
//   Widget build(BuildContext context) {
//     final c = Get.put(
//       EditRetailerController(
//         retailerId: widget.retailerId,
//         data: widget.data,
//       ),
//     );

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
//                     "Edit Retailer",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 20),

//               /// FORM
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(18),
//                 ),
//                 child: Column(
//                   children: [

//                     /// IMAGE
//                     GestureDetector(
//                       onTap: () => c.pickImage(),
//                       child: Obx(() {
//                         final picked = c.selectedImage.value;
//                         final url = c.existingImageUrl.value;

//                         DecorationImage? img;

//                         if (picked != null) {
//                           img = DecorationImage(
//                             image: FileImage(picked),
//                             fit: BoxFit.cover,
//                           );
//                         } else if (url.isNotEmpty) {
//                           img = DecorationImage(
//                             image: NetworkImage(url),
//                             fit: BoxFit.cover,
//                           );
//                         }

//                         return Container(
//                           height: 110,
//                           width: 110,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: const Color(0xFFF2F4F8),
//                             image: img,
//                           ),
//                           child: img == null
//                               ? SvgPicture.asset("assets/icons/camera.svg", width: 30)
//                               : null,
//                         );
//                       }),
//                     ),

//                     const SizedBox(height: 20),

//                     _field("Retailer Name", c.retailerName),
//                     _field("Company Name", c.companyName),
//                     _field("Retailer Phone", c.phone),

//                     /// ❌ EMAIL NOT EDITABLE
//                     _field("Email", c.email, enabled: false),

//                     _field("State", c.state),
//                     _field("City", c.city),
//                     _field("Full Address", c.address, maxLines: 3),
//                     _field("GST Number", c.gst),

//                     const SizedBox(height: 16),


//                     const SizedBox(height: 120),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),

//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: Obx(() {
//         return CommonBottomButtonUpdate(
//           title: c.isUpdating.value ? "Updating..." : "Update",
//           onTap: c.updateRetailer,
//         );
//       }),
//     );
//   }

//   Widget _circleBack() {
//     return GestureDetector(
//       onTap: Get.back,
//       child: const CircleAvatar(
//         backgroundColor: Color(0xFFF1F3F7),
//         child: Icon(Icons.arrow_back),
//       ),
//     );
//   }

//   Widget _field(
//       String hint,
//       TextEditingController controller, {
//         bool enabled = true,
//         bool obscure = false,
//         int maxLines = 1,
//       }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: TextField(
//         controller: controller,
//         enabled: enabled,
//         obscureText: obscure,
//         maxLines: maxLines,
//         decoration: InputDecoration(
//           hintText: hint,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(14),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:ZTSecurity/app/utils/common_bottom_button.dart';
import '../add_retailer/add_retailer_controller.dart';
import 'package:ZTSecurity/model/retailer_details_response.dart';
import 'edit_retailer_controller.dart';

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
// ──────────────────────────────────────────────────────────────────────────

class EditRetailerPage extends StatefulWidget {
  final String retailerId;
  final RetailerDetailsData data;

  const EditRetailerPage({
    super.key,
    required this.retailerId,
    required this.data,
  });

  @override
  State<EditRetailerPage> createState() => _EditRetailerPageState();
}

class _EditRetailerPageState extends State<EditRetailerPage> {
  @override
  Widget build(BuildContext context) {
    final c = Get.put(
      EditRetailerController(
        retailerId: widget.retailerId,
        data: widget.data,
      ),
    );

    return Scaffold(
      backgroundColor: _kBg,                          // ✅ orange bg
      body: Column(
        children: [
          // ── Header ────────────────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 50, 16, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [_kPrimary, _kPrimaryL],      // ✅ orange gradient
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Row(
              children: [
                _circleBack(),
                const SizedBox(width: 12),
                const Text(
                  "Edit Retailer",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,               // ✅ white title
                  ),
                ),
              ],
            ),
          ),

          // ── Body ──────────────────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 8),

                  // ── Form Card ────────────────────────────────────────
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: _kCard,                   // ✅ white card
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: _kBorder, width: 1), // ✅ orange border
                      boxShadow: [
                        BoxShadow(
                          color: _kPrimary.withOpacity(0.06),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [

                        // ── Image Picker ──────────────────────────────
                        GestureDetector(
                          onTap: () => c.pickImage(),
                          child: Obx(() {
                            final picked = c.selectedImage.value;
                            final url = c.existingImageUrl.value;

                            DecorationImage? img;
                            if (picked != null) {
                              img = DecorationImage(
                                image: FileImage(picked),
                                fit: BoxFit.cover,
                              );
                            } else if (url.isNotEmpty) {
                              img = DecorationImage(
                                image: NetworkImage(url),
                                fit: BoxFit.cover,
                              );
                            }

                            return Stack(
                              alignment: Alignment.bottomRight,
                              children: [
                                Container(
                                  height: 110,
                                  width: 110,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: _kBg,       // ✅ orange tint bg
                                    border: Border.all(
                                      color: _kBorder,
                                      width: 2,
                                    ),
                                    image: img,
                                  ),
                                  child: img == null
                                      ? Icon(Icons.camera_alt_outlined,
                                          size: 30, color: _kPrimary) // ✅ orange icon
                                      : null,
                                ),
                                // ── Camera Badge ──────────────────────
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: const BoxDecoration(
                                    color: _kPrimary,  // ✅ orange badge
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.edit,
                                    size: 14,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            );
                          }),
                        ),

                        const SizedBox(height: 20),

                        _field("Retailer Name", c.retailerName),
                        _field("Company Name", c.companyName),
                        _field("Retailer Phone", c.phone),
                        _field("Email", c.email, enabled: false),
                        _field("State", c.state),
                        _field("City", c.city),
                        _field("Full Address", c.address, maxLines: 3),
                        _field("GST Number", c.gst),

                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // ── Bottom Button ────────────────────────────────────────────────
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Obx(() {
        return CommonBottomButtonUpdate(
          title: c.isUpdating.value ? "Updating..." : "Update",
          onTap: c.updateRetailer,
        );
      }),
    );
  }

  // ── Back Button ──────────────────────────────────────────────────────────
  Widget _circleBack() {
    return GestureDetector(
      onTap: Get.back,
      child: Container(
        height: 38,
        width: 38,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.22),       // ✅ white tint
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.arrow_back_ios_new,
          color: Colors.white,                         // ✅ white icon
          size: 16,
        ),
      ),
    );
  }

  // ── Input Field ──────────────────────────────────────────────────────────
  Widget _field(
    String hint,
    TextEditingController controller, {
    bool enabled = true,
    bool obscure = false,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        enabled: enabled,
        obscureText: obscure,
        maxLines: maxLines,
        style: const TextStyle(
          color: _kNavy,                               // ✅ navy input text
          fontSize: 14,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: _kTextGrey,                         // ✅ grey hint
            fontSize: 13,
          ),
          filled: true,
          fillColor: enabled ? _kCard : _kBg,         // ✅ disabled = warm bg
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _kBorder, width: 1.2), // ✅ orange border
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _kPrimary, width: 1.5), // ✅ orange focus
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: _kBorder.withOpacity(0.5),        // ✅ faded border when disabled
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}