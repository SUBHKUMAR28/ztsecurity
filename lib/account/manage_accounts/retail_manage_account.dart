// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:signature/signature.dart';
// import 'package:ZTSecurity/account/manage_accounts/manage_account_controlller.dart';
// import 'package:ZTSecurity/account/widget/rounded_field.dart';

// class ManageAccountScreen extends GetView<ManageAccountController> {

//   const ManageAccountScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final ctrl = controller;
//     final screenWidth = MediaQuery.of(context).size.width;

//     return Scaffold(
//       backgroundColor: const Color(0xFFEAF0FF), // light gradient color imitation
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: GestureDetector(
//           onTap: () => Get.back(),
//           child: Container(
//             margin: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(Icons.arrow_back, color: Colors.black),
//           ),
//         ),
//         title: const Text(
//           'Manage Account',
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
//         ),
//       ),
//       body: Obx(
//             () => SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//           child: Column(
//             children: [
//               const SizedBox(height: 8),

//               Center(
//                 child: Column(
//                   children: [
//                     CircleAvatar(
//                       radius: 48,
//                       backgroundColor: Colors.grey.shade200,

//                       child: ClipOval(
//                         child: controller.profileImagePath.value != null &&
//                             controller.profileImagePath.value!.isNotEmpty
//                             ? Image.file(
//                           File(controller.profileImagePath.value!),
//                           width: 96,
//                           height: 96,
//                           fit: BoxFit.cover,
//                         )
//                             : (controller.userImageUrl.value.isNotEmpty
//                             ? Image.network(
//                           controller.userImageUrl.value,
//                           width: 96,
//                           height: 96,
//                           fit: BoxFit.cover,
//                           errorBuilder: (_, __, ___) => SvgPicture.asset(
//                             'assets/accounts/name.svg',
//                             width: 86,
//                             height: 86,
//                             fit: BoxFit.cover,
//                           ),
//                         )
//                             : SvgPicture.asset(
//                           'assets/accounts/name.svg',
//                           width: 86,
//                           height: 86,
//                           fit: BoxFit.cover,
//                         )),
//                       ),

//                     ),
//                     const SizedBox(height: 8),
//                     GestureDetector(
//                       onTap: () => _showImagePickOptions(context),
//                       child: const Text(
//                         'Edit Photo',
//                         style: TextStyle(
//                             color: Colors.black54, fontWeight: FontWeight.w600),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 18),

//               // Fields
//               RoundedField(
//                 iconPath: 'assets/accounts/building.svg',
//                 text: ctrl.company.value.isEmpty
//                     ? 'Company Name'
//                     : ctrl.company.value,
//                 onTap: () => _showEditFieldDialog(context, 'Company', ctrl.company),
//               ),

//               RoundedField(
//                 iconPath: 'assets/accounts/name.svg',
//                 text:
//                 ctrl.fullName.value.isEmpty ? 'Full name' : ctrl.fullName.value,
//                 onTap: () => _showEditFieldDialog(context, 'Full Name', ctrl.fullName),
//               ),

//               RoundedField(
//                 iconPath: 'assets/accounts/sms.svg',
//                 text: ctrl.email.value.isEmpty ? 'Email' : ctrl.email.value,
//                 onTap: () => _showEditFieldDialog(context, 'Email', ctrl.email),
//               ),

//               RoundedField(
//                 iconPath: 'assets/accounts/call.svg',
//                 text: ctrl.phone.value.isEmpty ? '+1 234 567 890' : ctrl.phone.value,
//                 onTap: () => _showEditFieldDialog(context, 'Phone', ctrl.phone),
//               ),

//               RoundedField(
//                 iconPath: 'assets/accounts/calendar.svg',
//                 text: ctrl.dob.value.isEmpty ? 'DOB' : ctrl.dob.value,
//                 onTap: () => ctrl.showDobPicker(context),
//               ),

//               RoundedField(
//                 iconPath: 'assets/accounts/address.svg',
//                 text: ctrl.address.value.isEmpty ? 'Address' : ctrl.address.value,
//                 onTap: () => _showEditFieldDialog(context, 'Address', ctrl.address,
//                     multiline: true),
//               ),

//               RoundedField(
//                 iconPath: 'assets/accounts/location.svg',
//                 text: ctrl.city.value.isEmpty ? 'City' : ctrl.city.value,
//                 onTap: () => _showEditFieldDialog(context, 'City', ctrl.city),
//               ),

//               RoundedField(
//                 iconPath: 'assets/accounts/gst.svg',
//                 text: ctrl.gst.value.isEmpty ? 'GST No' : ctrl.gst.value,
//                 onTap: () => _showEditFieldDialog(context, 'GST', ctrl.gst),
//               ),

//               const SizedBox(height: 12),

//               // Signature block
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 14,vertical: 14),
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(14),
//                     border: Border.all(color: Colors.grey.shade200),

//                     color: Colors.white
//                 ),
//                   child: _buildSignatureBlock(context)),

//               const SizedBox(height: 24),
//               const SizedBox(height: 100),
//             ],
//           ),
//         ),
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: Obx(() {     // ← HERE
//         return Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               width: MediaQuery.of(context).size.width,
//               decoration: const BoxDecoration(
//                 color: Color(0xFFDFE1E7),
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(32),
//                   topRight: Radius.circular(32),
//                 ),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 13),
//                 child: ElevatedButton(
//                   onPressed: ctrl.isLoading.value
//                       ? null
//                       : () => ctrl.updateProfile(),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF3B5AF6),
//                     padding: const EdgeInsets.symmetric(vertical: 18),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                     elevation: 6,
//                   ),
//                   child: ctrl.isLoading.value
//                       ? const SizedBox(
//                     height: 20,
//                     width: 20,
//                     child: CircularProgressIndicator(
//                       valueColor: AlwaysStoppedAnimation(Colors.white),
//                       strokeWidth: 2,
//                     ),
//                   )
//                       : const Text(
//                     'Save Changes',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         );
//       }),
//     );

//   }

  
//   Widget _buildSignatureBlock(BuildContext context) {
//     final ctrl = controller;
//     final height = 150.0;

//     return Obx(() {
//       final signatureUrl = ctrl.signatureUrl;
//       final isEditing = ctrl.isEditingSignature.value;

//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               const Expanded(
//                 child: Text(
//                   'Customer Signature*',
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//                 ),
//               ),

//               /// ✏️ EDIT BUTTON
//               GestureDetector(
//                 onTap: () {
//                   ctrl.startSignatureEdit();
//                 },
//                 child: Text(
//                   isEditing ? 'Editing...' : 'Edit',
//                   style: const TextStyle(
//                       color: Colors.blue, fontWeight: FontWeight.w600),
//                 ),
//               ),

//               const SizedBox(width: 12),

//               /// 🔴 RESET
//               GestureDetector(
//                 onTap: () {
//                   ctrl.resetSignature();
//                 },
//                 child: const Text(
//                   'Reset',
//                   style: TextStyle(color: Colors.red, fontWeight: FontWeight.w600),
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 10),

//           Container(
//             height: height,
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(14),
//               border: Border.all(color: Colors.grey.shade200),
//             ),

//             /// 🔥 MAIN LOGIC (FIXED)
//             child: () {

//               /// ✅ EDIT MODE → draw
//               if (isEditing) {
//                 return Signature(
//                   controller: ctrl.signatureController,
//                   backgroundColor: Colors.white,
//                 );
//               }

//               /// ✅ VIEW MODE → show image (LOCAL + NETWORK FIX)
//               if (signatureUrl.isNotEmpty) {

//                 /// 🔥 LOCAL FILE (instant update)
//                 if (signatureUrl.startsWith('/')) {
//                   return GestureDetector(
//                     onTap: () => ctrl.startSignatureEdit(),
//                     child: Image.file(
//                       File(signatureUrl),
//                       fit: BoxFit.contain,
//                     ),
//                   );
//                 }

//                 /// 🌐 NETWORK IMAGE
//                 return GestureDetector(
//                   onTap: () => ctrl.startSignatureEdit(),
//                   child: Image.network(
//                     signatureUrl,
//                     fit: BoxFit.contain,
//                     errorBuilder: (_, __, ___) {
//                       return const Center(child: Text("Failed to load signature"));
//                     },
//                   ),
//                 );
//               }

//               /// fallback → draw
//               return Signature(
//                 controller: ctrl.signatureController,
//                 backgroundColor: Colors.white,
//               );
//             }(),
//           ),
//         ],
//       );
//     });
//   }
//   void _showImagePickOptions(BuildContext context) {
//     final ctrl = controller;
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.white,
//       shape:
//       const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
//       builder: (_) {
//         return SafeArea(
//           child: Wrap(
//             children: [
//               ListTile(
//                 leading: const Icon(Icons.camera_alt),
//                 title: const Text('Camera'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   ctrl.pickProfileImage(ImageSource.camera);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.photo_library),
//                 title: const Text('Gallery'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   ctrl.pickProfileImage(ImageSource.gallery);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.close),
//                 title: const Text('Cancel'),
//                 onTap: () => Navigator.pop(context),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   // Generic edit dialog for text fields
//   void _showEditFieldDialog(
//       BuildContext context, String label, RxString target,
//       {bool multiline = false}) {
//     final textController = TextEditingController(text: target.value);
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text('Edit $label'),
//         content: TextField(
//           controller: textController,
//           maxLines: multiline ? 4 : 1,
//           keyboardType: multiline ? TextInputType.multiline : TextInputType.text,
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               target.value = textController.text.trim();
//               Navigator.pop(context);
//             },
//             child: const Text('Save'),
//           ),
//         ],
//       ),
//     );
//   }
// }


// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:signature/signature.dart';
// import 'package:ZTSecurity/account/manage_accounts/manage_account_controlller.dart';
// import 'package:ZTSecurity/account/widget/rounded_field.dart';

// // ─── COLORS ──────────────────────────────────────────────────────────────────
// const _kOrange       = Color(0xFFFF7A2F);
// const _kOrangeDark   = Color(0xFFFF6F00);
// const _kBg           = Color(0xFFFFF5EE);
// const _kCard         = Colors.white;
// const _kBorder       = Color(0xFFF0D0B0);
// const _kIconBg       = Color(0xFFFFF0E6);
// const _kIconColor    = Color(0xFFE85D04);
// const _kBottomBg     = Color(0xFFFFECD8);
// const _kTextDark     = Color(0xFF2A1500);
// const _kTextMuted    = Color(0xFFC0A090);
// const _kArrow        = Color(0xFFC08060);

// class ManageAccountScreen extends GetView<ManageAccountController> {
//   const ManageAccountScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final ctrl = controller;

//     return Scaffold(
//       backgroundColor: _kBg,
//       // ── APP BAR ────────────────────────────────────────────────────────────
//       appBar: AppBar(
//         backgroundColor: _kOrange,
//         elevation: 0,
//         leading: GestureDetector(
//           onTap: () => Get.back(),
//           child: Container(
//             margin: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.22),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
//           ),
//         ),
//         title: const Text(
//           'Manage Account',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.w600,
//             fontSize: 18,
//           ),
//         ),
//       ),

//       // ── BODY ───────────────────────────────────────────────────────────────
//       body: Obx(
//         () => SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//           child: Column(
//             children: [
//               // ── AVATAR ───────────────────────────────────────────────────
//               _AvatarSection(ctrl: ctrl, onPickImage: () => _showImagePickOptions(context)),

//               const SizedBox(height: 20),

//               // ── FIELDS ───────────────────────────────────────────────────
//               _FieldTile(
//                 icon: Icons.business_outlined,
//                 hint: 'Company Name',
//                 value: ctrl.company.value,
//                 onTap: () => _showEditFieldDialog(context, 'Company', ctrl.company),
//               ),
//               _FieldTile(
//                 icon: Icons.person_outline,
//                 hint: 'Full Name',
//                 value: ctrl.fullName.value,
//                 onTap: () => _showEditFieldDialog(context, 'Full Name', ctrl.fullName),
//               ),
//               _FieldTile(
//                 icon: Icons.email_outlined,
//                 hint: 'Email',
//                 value: ctrl.email.value,
//                 onTap: () => _showEditFieldDialog(context, 'Email', ctrl.email),
//               ),
//               _FieldTile(
//                 icon: Icons.phone_outlined,
//                 hint: '+1 234 567 890',
//                 value: ctrl.phone.value,
//                 onTap: () => _showEditFieldDialog(context, 'Phone', ctrl.phone),
//               ),
//               _FieldTile(
//                 icon: Icons.calendar_today_outlined,
//                 hint: 'Date of Birth',
//                 value: ctrl.dob.value,
//                 onTap: () => ctrl.showDobPicker(context),
//               ),
//               _FieldTile(
//                 icon: Icons.location_on_outlined,
//                 hint: 'Address',
//                 value: ctrl.address.value,
//                 onTap: () => _showEditFieldDialog(
//                   context, 'Address', ctrl.address,
//                   multiline: true,
//                 ),
//               ),
//               _FieldTile(
//                 icon: Icons.map_outlined,
//                 hint: 'City',
//                 value: ctrl.city.value,
//                 onTap: () => _showEditFieldDialog(context, 'City', ctrl.city),
//               ),
//               _FieldTile(
//                 icon: Icons.receipt_outlined,
//                 hint: 'GST No',
//                 value: ctrl.gst.value,
//                 onTap: () => _showEditFieldDialog(context, 'GST', ctrl.gst),
//               ),

//               const SizedBox(height: 14),

//               // ── SIGNATURE BLOCK ───────────────────────────────────────────
//               _SignatureBlock(ctrl: ctrl),

//               const SizedBox(height: 120),
//             ],
//           ),
//         ),
//       ),

//       // ── SAVE BUTTON ────────────────────────────────────────────────────────
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: Obx(() {
//         return Container(
//           width: MediaQuery.of(context).size.width,
//           decoration: const BoxDecoration(
//             color: _kBottomBg,
//             borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
//             border: Border(top: BorderSide(color: _kBorder, width: 0.5)),
//           ),
//           padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
//           child: ElevatedButton(
//             onPressed: ctrl.isLoading.value ? null : () => ctrl.updateProfile(),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: _kOrangeDark,
//               disabledBackgroundColor: _kOrangeDark.withOpacity(0.5),
//               padding: const EdgeInsets.symmetric(vertical: 16),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               elevation: 0,
//             ),
//             child: ctrl.isLoading.value
//                 ? const SizedBox(
//                     height: 20,
//                     width: 20,
//                     child: CircularProgressIndicator(
//                       valueColor: AlwaysStoppedAnimation(Colors.white),
//                       strokeWidth: 2,
//                     ),
//                   )
//                 : const Text(
//                     'Save Changes',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//           ),
//         );
//       }),
//     );
//   }

//   // ── IMAGE PICKER (same logic) ───────────────────────────────────────────────
//   void _showImagePickOptions(BuildContext context) {
//     final ctrl = controller;
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (_) => SafeArea(
//         child: Wrap(
//           children: [
//             ListTile(
//               leading: const Icon(Icons.camera_alt_outlined, color: _kIconColor),
//               title: const Text('Camera'),
//               onTap: () {
//                 Navigator.pop(context);
//                 ctrl.pickProfileImage(ImageSource.camera);
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.photo_library_outlined, color: _kIconColor),
//               title: const Text('Gallery'),
//               onTap: () {
//                 Navigator.pop(context);
//                 ctrl.pickProfileImage(ImageSource.gallery);
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.close, color: Colors.grey),
//               title: const Text('Cancel'),
//               onTap: () => Navigator.pop(context),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── EDIT DIALOG (same logic) ────────────────────────────────────────────────
//   void _showEditFieldDialog(
//     BuildContext context,
//     String label,
//     RxString target, {
//     bool multiline = false,
//   }) {
//     final textController = TextEditingController(text: target.value);
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         title: Text('Edit $label'),
//         content: TextField(
//           controller: textController,
//           maxLines: multiline ? 4 : 1,
//           keyboardType:
//               multiline ? TextInputType.multiline : TextInputType.text,
//           decoration: InputDecoration(
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(color: _kBorder),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(color: _kOrange, width: 1.5),
//             ),
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               target.value = textController.text.trim();
//               Navigator.pop(context);
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: _kOrangeDark,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12)),
//               elevation: 0,
//             ),
//             child: const Text('Save', style: TextStyle(color: Colors.white)),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── AVATAR SECTION ───────────────────────────────────────────────────────────
// class _AvatarSection extends StatelessWidget {
//   final ManageAccountController ctrl;
//   final VoidCallback onPickImage;
//   const _AvatarSection({required this.ctrl, required this.onPickImage});

//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       final localPath = ctrl.profileImagePath.value;
//       final networkUrl = ctrl.userImageUrl.value;

//       Widget avatarChild;
//       if (localPath != null && localPath.isNotEmpty) {
//         avatarChild = Image.file(File(localPath),
//             width: 96, height: 96, fit: BoxFit.cover);
//       } else if (networkUrl.isNotEmpty) {
//         avatarChild = Image.network(
//           networkUrl,
//           width: 96,
//           height: 96,
//           fit: BoxFit.cover,
//           errorBuilder: (_, __, ___) => SvgPicture.asset(
//             'assets/accounts/name.svg',
//             width: 52,
//             height: 52,
//           ),
//         );
//       } else {
//         avatarChild = SvgPicture.asset(
//           'assets/accounts/name.svg',
//           width: 52,
//           height: 52,
//         );
//       }

//       return Column(
//         children: [
//           Stack(
//             alignment: Alignment.bottomRight,
//             children: [
//               Container(
//                 width: 90,
//                 height: 90,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   border: Border.all(color: _kOrange, width: 2.5),
//                   color: _kIconBg,
//                 ),
//                 child: ClipOval(child: avatarChild),
//               ),
//               GestureDetector(
//                 onTap: onPickImage,
//                 child: Container(
//                   width: 28,
//                   height: 28,
//                   decoration: const BoxDecoration(
//                     color: _kOrangeDark,
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(Icons.camera_alt,
//                       size: 15, color: Colors.white),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 8),
//           GestureDetector(
//             onTap: onPickImage,
//             child: const Text(
//               'Edit Photo',
//               style: TextStyle(
//                 color: _kIconColor,
//                 fontWeight: FontWeight.w600,
//                 fontSize: 13,
//               ),
//             ),
//           ),
//         ],
//       );
//     });
//   }
// }

// // ─── FIELD TILE ───────────────────────────────────────────────────────────────
// class _FieldTile extends StatelessWidget {
//   final IconData icon;
//   final String hint;
//   final String value;
//   final VoidCallback onTap;

//   const _FieldTile({
//     required this.icon,
//     required this.hint,
//     required this.value,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final hasValue = value.isNotEmpty;
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 10),
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: _kBorder, width: 0.5),
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: 36,
//               height: 36,
//               decoration: BoxDecoration(
//                 color: _kIconBg,
//                 borderRadius: BorderRadius.circular(9),
//               ),
//               child: Icon(icon, size: 19, color: _kIconColor),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Text(
//                 hasValue ? value : hint,
//                 style: TextStyle(
//                   fontSize: 13,
//                   color: hasValue ? _kTextDark : _kTextMuted,
//                   fontWeight:
//                       hasValue ? FontWeight.w500 : FontWeight.w400,
//                 ),
//               ),
//             ),
//             const Icon(Icons.chevron_right, size: 18, color: _kArrow),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── SIGNATURE BLOCK ──────────────────────────────────────────────────────────
// class _SignatureBlock extends StatelessWidget {
//   final ManageAccountController ctrl;
//   const _SignatureBlock({required this.ctrl});

//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       final signatureUrl = ctrl.signatureUrl;
//       final isEditing = ctrl.isEditingSignature.value;

//       return Container(
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: _kBorder, width: 0.5),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // ── HEADER ───────────────────────────────────────────────────
//             Row(
//               children: [
//                 Container(
//                   width: 34,
//                   height: 34,
//                   decoration: BoxDecoration(
//                     color: _kIconBg,
//                     borderRadius: BorderRadius.circular(9),
//                   ),
//                   child: const Icon(Icons.draw_outlined,
//                       size: 18, color: _kIconColor),
//                 ),
//                 const SizedBox(width: 10),
//                 const Expanded(
//                   child: Text(
//                     'Customer Signature',
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                       color: _kTextDark,
//                     ),
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () => ctrl.startSignatureEdit(),
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 12, vertical: 5),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFE8F0FF),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Text(
//                       isEditing ? 'Editing...' : 'Edit',
//                       style: const TextStyle(
//                         fontSize: 12,
//                         color: Color(0xFF185FA5),
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 GestureDetector(
//                   onTap: () => ctrl.resetSignature(),
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 12, vertical: 5),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFFCEBEB),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: const Text(
//                       'Reset',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Color(0xFFA32D2D),
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 12),

//             // ── CANVAS ───────────────────────────────────────────────────
//             Container(
//               height: 140,
//               decoration: BoxDecoration(
//                 color: const Color(0xFFFFF8F5),
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(
//                   color: isEditing ? _kOrange : _kBorder,
//                   width: isEditing ? 1.5 : 0.5,
//                 ),
//               ),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(12),
//                 child: () {
//                   if (isEditing) {
//                     return Signature(
//                       controller: ctrl.signatureController,
//                       backgroundColor: Colors.transparent,
//                     );
//                   }
//                   if (signatureUrl.isNotEmpty) {
//                     if (signatureUrl.startsWith('/')) {
//                       return GestureDetector(
//                         onTap: () => ctrl.startSignatureEdit(),
//                         child: Image.file(File(signatureUrl),
//                             fit: BoxFit.contain),
//                       );
//                     }
//                     return GestureDetector(
//                       onTap: () => ctrl.startSignatureEdit(),
//                       child: Image.network(
//                         signatureUrl,
//                         fit: BoxFit.contain,
//                         errorBuilder: (_, __, ___) => const Center(
//                           child: Text("Failed to load signature",
//                               style: TextStyle(color: _kTextMuted)),
//                         ),
//                       ),
//                     );
//                   }
//                   return Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.draw_outlined,
//                             size: 32, color: _kBorder),
//                         const SizedBox(height: 6),
//                         const Text(
//                           'Tap "Edit" to draw signature',
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: _kTextMuted,
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 }(),
//               ),
//             ),
//           ],
//         ),
//       );
//     });
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:signature/signature.dart';
import 'package:ZTSecurity/account/manage_accounts/manage_account_controlller.dart';
// import 'package:ZTSecurity/account/widget/rounded_field.dart';

// ─── COLORS ───────────────────────────────────────────────────────────────────
const _kOrange     = Color(0xFFFF7A2F);
const _kOrangeDark = Color(0xFFFF6F00);
const _kBg         = Color(0xFFFFF5EE);
const _kCard       = Colors.white;
const _kBorder     = Color(0xFFF0D0B0);
const _kIconBg     = Color(0xFFFFF0E6);
const _kIconColor  = Color(0xFFE85D04);
const _kBottomBg   = Color(0xFFFFECD8);
const _kTextDark   = Color(0xFF2A1500);
const _kTextMuted  = Color(0xFFC0A090);
const _kArrow      = Color(0xFFC08060);

class ManageAccountScreen extends GetView<ManageAccountController> {
  const ManageAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller;

    return Scaffold(
      backgroundColor: _kBg,

      // ── APP BAR ──────────────────────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: _kOrange,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.22),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
          ),
        ),
        title: const Text(
          'Manage Account',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ),

      // ── BODY ─────────────────────────────────────────────────────────────
      body: Obx(
        () => SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── AVATAR ─────────────────────────────────────────────────
              _AvatarSection(
                ctrl: ctrl,
                onPickImage: () => _showImagePickOptions(context),
              ),

              const SizedBox(height: 24),

              // ── SECTION LABEL ──────────────────────────────────────────
              _sectionLabel("Personal Info"),
              const SizedBox(height: 10),

              _FieldTile(
                icon: Icons.person_outline,
                hint: 'Full Name',
                value: ctrl.fullName.value,
                onTap: () =>
                    _showEditFieldDialog(context, 'Full Name', ctrl.fullName),
              ),
              _FieldTile(
                icon: Icons.email_outlined,
                hint: 'Email',
                value: ctrl.email.value,
                onTap: () =>
                    _showEditFieldDialog(context, 'Email', ctrl.email),
              ),
              _FieldTile(
                icon: Icons.phone_outlined,
                hint: '+1 234 567 890',
                value: ctrl.phone.value,
                onTap: () =>
                    _showEditFieldDialog(context, 'Phone', ctrl.phone),
              ),

              const SizedBox(height: 10),

              // ── SECTION LABEL ──────────────────────────────────────────
              _sectionLabel("Business Info"),
              const SizedBox(height: 10),

              _FieldTile(
                icon: Icons.business_outlined,
                hint: 'Company Name',
                value: ctrl.company.value,
                onTap: () =>
                    _showEditFieldDialog(context, 'Company', ctrl.company),
              ),
              _FieldTile(
                icon: Icons.receipt_outlined,
                hint: 'GST No',
                value: ctrl.gst.value,
                onTap: () => _showEditFieldDialog(context, 'GST', ctrl.gst),
              ),

              const SizedBox(height: 20),

              // ── SECTION LABEL ──────────────────────────────────────────
              _sectionLabel("Location"),
              const SizedBox(height: 10),

              _FieldTile(
                icon: Icons.location_on_outlined,
                hint: 'Address',
                value: ctrl.address.value,
                onTap: () => _showEditFieldDialog(
                  context, 'Address', ctrl.address,
                  multiline: true,
                ),
              ),
              _FieldTile(
                icon: Icons.map_outlined,
                hint: 'City',
                value: ctrl.city.value,
                onTap: () =>
                    _showEditFieldDialog(context, 'City', ctrl.city),
              ),

              const SizedBox(height: 20),

              // ── SIGNATURE ─────────────────────────────────────────────
              _sectionLabel("Signature"),
              const SizedBox(height: 10),

              _SignatureBlock(ctrl: ctrl),

              const SizedBox(height: 120),
            ],
          ),
        ),
      ),

      // ── SAVE BUTTON ──────────────────────────────────────────────────────
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Obx(() {
        return Container(
          width: MediaQuery.of(context).size.width,
          decoration: const BoxDecoration(
            color: _kBottomBg,
            borderRadius:
                BorderRadius.vertical(top: Radius.circular(28)),
            border: Border(
                top: BorderSide(color: _kBorder, width: 0.5)),
          ),
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
          child: ElevatedButton(
            onPressed:
                ctrl.isLoading.value ? null : () => ctrl.updateProfile(),
            style: ElevatedButton.styleFrom(
              backgroundColor: _kOrangeDark,
              disabledBackgroundColor: _kOrangeDark.withOpacity(0.5),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: 0,
            ),
            child: ctrl.isLoading.value
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation(Colors.white),
                      strokeWidth: 2,
                    ),
                  )
                : const Text(
                    'Save Changes',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        );
      }),
    );
  }

  // ── SECTION LABEL ──────────────────────────────────────────────────────────
  Widget _sectionLabel(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: _kOrangeDark,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: _kTextDark,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  // ── IMAGE PICKER ───────────────────────────────────────────────────────────
  void _showImagePickOptions(BuildContext context) {
    final ctrl = controller;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined,
                  color: _kIconColor),
              title: const Text('Camera'),
              onTap: () {
                Navigator.pop(context);
                ctrl.pickProfileImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined,
                  color: _kIconColor),
              title: const Text('Gallery'),
              onTap: () {
                Navigator.pop(context);
                ctrl.pickProfileImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading:
                  const Icon(Icons.close, color: Colors.grey),
              title: const Text('Cancel'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  // ── EDIT DIALOG ────────────────────────────────────────────────────────────
  void _showEditFieldDialog(
    BuildContext context,
    String label,
    RxString target, {
    bool multiline = false,
  }) {
    final textController =
        TextEditingController(text: target.value);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)),
        title: Text('Edit $label'),
        content: TextField(
          controller: textController,
          maxLines: multiline ? 4 : 1,
          keyboardType: multiline
              ? TextInputType.multiline
              : TextInputType.text,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: _kBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: _kOrange, width: 1.5),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel',
                style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              target.value = textController.text.trim();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _kOrangeDark,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 0,
            ),
            child: const Text('Save',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

// ─── AVATAR SECTION ───────────────────────────────────────────────────────────
class _AvatarSection extends StatelessWidget {
  final ManageAccountController ctrl;
  final VoidCallback onPickImage;
  const _AvatarSection(
      {required this.ctrl, required this.onPickImage});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final localPath = ctrl.profileImagePath.value;
      final networkUrl = ctrl.userImageUrl.value;

      Widget avatarChild;
      if (localPath != null && localPath.isNotEmpty) {
        avatarChild = Image.file(File(localPath),
            width: 96, height: 96, fit: BoxFit.cover);
      } else if (networkUrl.isNotEmpty) {
        avatarChild = Image.network(
          networkUrl,
          width: 96,
          height: 96,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => SvgPicture.asset(
            'assets/accounts/name.svg',
            width: 52,
            height: 52,
          ),
        );
      } else {
        avatarChild = SvgPicture.asset(
          'assets/accounts/name.svg',
          width: 52,
          height: 52,
        );
      }

      return Row(
        children: [
          // ── AVATAR ───────────────────────────────────────────────────
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 86,
                height: 86,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border:
                      Border.all(color: _kOrange, width: 2.5),
                  color: _kIconBg,
                ),
                child: ClipOval(child: avatarChild),
              ),
              GestureDetector(
                onTap: onPickImage,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: const BoxDecoration(
                    color: _kOrangeDark,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.camera_alt,
                      size: 14, color: Colors.white),
                ),
              ),
            ],
          ),

          const SizedBox(width: 16),

          // ── NAME + EDIT ───────────────────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ctrl.fullName.value.isNotEmpty
                      ? ctrl.fullName.value
                      : "Your Name",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: _kTextDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  ctrl.email.value.isNotEmpty
                      ? ctrl.email.value
                      : "your@email.com",
                  style: const TextStyle(
                    fontSize: 12,
                    color: _kTextMuted,
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: onPickImage,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: _kIconBg,
                      borderRadius: BorderRadius.circular(20),
                      border:
                          Border.all(color: _kBorder, width: 0.5),
                    ),
                    child: const Text(
                      'Edit Photo',
                      style: TextStyle(
                        color: _kIconColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    });
  }
}

// ─── FIELD TILE ───────────────────────────────────────────────────────────────
class _FieldTile extends StatelessWidget {
  final IconData icon;
  final String hint;
  final String value;
  final VoidCallback onTap;

  const _FieldTile({
    required this.icon,
    required this.hint,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasValue = value.isNotEmpty;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(
            horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: _kCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _kBorder, width: 0.5),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: _kIconBg,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(icon, size: 19, color: _kIconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                hasValue ? value : hint,
                style: TextStyle(
                  fontSize: 13,
                  color: hasValue ? _kTextDark : _kTextMuted,
                  fontWeight: hasValue
                      ? FontWeight.w500
                      : FontWeight.w400,
                ),
              ),
            ),
            const Icon(Icons.chevron_right,
                size: 18, color: _kArrow),
          ],
        ),
      ),
    );
  }
}

// ─── SIGNATURE BLOCK ──────────────────────────────────────────────────────────
class _SignatureBlock extends StatelessWidget {
  final ManageAccountController ctrl;
  const _SignatureBlock({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final signatureUrl = ctrl.signatureUrl;
      final isEditing = ctrl.isEditingSignature.value;

      return Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _kCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _kBorder, width: 0.5),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── HEADER ─────────────────────────────────────────────────
            Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: _kIconBg,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: const Icon(Icons.draw_outlined,
                      size: 18, color: _kIconColor),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Customer Signature',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: _kTextDark,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => ctrl.startSignatureEdit(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F0FF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isEditing ? 'Editing...' : 'Edit',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF185FA5),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => ctrl.resetSignature(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFCEBEB),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Reset',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFFA32D2D),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // ── CANVAS ─────────────────────────────────────────────────
            Container(
              height: 140,
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8F5),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isEditing ? _kOrange : _kBorder,
                  width: isEditing ? 1.5 : 0.5,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: () {
                  if (isEditing) {
                    return Signature(
                      controller: ctrl.signatureController,
                      backgroundColor: Colors.transparent,
                    );
                  }
                  if (signatureUrl.isNotEmpty) {
                    if (signatureUrl.startsWith('/')) {
                      return GestureDetector(
                        onTap: () => ctrl.startSignatureEdit(),
                        child: Image.file(
                            File(signatureUrl),
                            fit: BoxFit.contain),
                      );
                    }
                    return GestureDetector(
                      onTap: () => ctrl.startSignatureEdit(),
                      child: Image.network(
                        signatureUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) =>
                            const Center(
                          child: Text(
                            "Failed to load signature",
                            style:
                                TextStyle(color: _kTextMuted),
                          ),
                        ),
                      ),
                    );
                  }
                  return Center(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.draw_outlined,
                            size: 32, color: _kBorder),
                        SizedBox(height: 6),
                        Text(
                          'Tap "Edit" to draw signature',
                          style: TextStyle(
                            fontSize: 12,
                            color: _kTextMuted,
                          ),
                        ),
                      ],
                    ),
                  );
                }(),
              ),
            ),
          ],
        ),
      );
    });
  }
}



// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:signature/signature.dart';
// import 'package:ZTSecurity/account/manage_accounts/manage_account_controlller.dart';

// // COLORS SAME
// const _kOrange = Color(0xFFFF7A2F);
// const _kOrangeDark = Color(0xFFFF6F00);
// const _kBg = Color(0xFFFFF5EE);

// class ManageAccountScreen extends GetView<ManageAccountController> {
//   const ManageAccountScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final ctrl = controller;

//     return GestureDetector(
//       onTap: () {
//         FocusManager.instance.primaryFocus?.unfocus();
//       },
//       child: Scaffold(
//         resizeToAvoidBottomInset: false,
//         backgroundColor: _kBg,

//         appBar: AppBar(
//           elevation: 0,
//           backgroundColor: _kBg,
//           leading: IconButton(
//             onPressed: () => Get.back(),
//             icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
//           ),
//           title: const Text(
//             "Manage Account",
//             style: TextStyle(
//               color: Colors.black,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//           centerTitle: true,
//         ),

//         body: Obx(
//           () => SingleChildScrollView(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [

//                 /// PROFILE CARD
//                 _profileHeader(ctrl),

//                 const SizedBox(height: 20),

//                 /// PERSONAL
//                 _sectionTitle("Personal Info"),

//                 _modernField(
//                   icon: Icons.person,
//                   title: "Full Name",
//                   value: ctrl.fullName.value,
//                   onTap: () =>
//                       _editDialog(context, "Full Name", ctrl.fullName),
//                 ),

//                 _modernField(
//                   icon: Icons.email,
//                   title: "Email",
//                   value: ctrl.email.value,
//                   onTap: () =>
//                       _editDialog(context, "Email", ctrl.email),
//                 ),

//                 _modernField(
//                   icon: Icons.phone,
//                   title: "Phone",
//                   value: ctrl.phone.value,
//                   onTap: () =>
//                       _editDialog(context, "Phone", ctrl.phone),
//                 ),

//                 const SizedBox(height: 16),

//                 /// BUSINESS
//                 _sectionTitle("Business Info"),

//                 _modernField(
//                   icon: Icons.business,
//                   title: "Company",
//                   value: ctrl.company.value,
//                   onTap: () =>
//                       _editDialog(context, "Company", ctrl.company),
//                 ),

//                 _modernField(
//                   icon: Icons.receipt,
//                   title: "GST Number",
//                   value: ctrl.gst.value,
//                   onTap: () =>
//                       _editDialog(context, "GST", ctrl.gst),
//                 ),

//                 const SizedBox(height: 16),

//                 /// LOCATION
//                 _sectionTitle("Location"),

//                 _modernField(
//                   icon: Icons.location_on,
//                   title: "Address",
//                   value: ctrl.address.value,
//                   onTap: () =>
//                       _editDialog(context, "Address", ctrl.address),
//                 ),

//                 _modernField(
//                   icon: Icons.map,
//                   title: "City",
//                   value: ctrl.city.value,
//                   onTap: () =>
//                       _editDialog(context, "City", ctrl.city),
//                 ),

//                 const SizedBox(height: 20),

//                 /// SIGNATURE
//                 _signatureBox(ctrl),

//                 const SizedBox(height: 120),
//               ],
//             ),
//           ),
//         ),

//         bottomNavigationBar: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Obx(
//               () => SizedBox(
//                 height: 58,
//                 child: ElevatedButton(
//                   onPressed: ctrl.isLoading.value
//                       ? null
//                       : () {
//                           FocusManager.instance.primaryFocus?.unfocus();
//                           ctrl.updateProfile();
//                         },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: _kOrangeDark,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(18),
//                     ),
//                   ),
//                   child: ctrl.isLoading.value
//                       ? const CircularProgressIndicator(
//                           color: Colors.white,
//                         )
//                       : const Text(
//                           "Save Changes",
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _profileHeader(ManageAccountController ctrl) {
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [
//             Color(0xFFFFA726),
//             Color(0xFFFF6F00),
//           ],
//         ),
//         borderRadius: BorderRadius.circular(24),
//       ),
//       child: Row(
//         children: [

//           Obx(() {
//             Widget img;

//             if (ctrl.profileImagePath.value != null) {
//               img = Image.file(
//                 File(ctrl.profileImagePath.value!),
//                 fit: BoxFit.cover,
//               );
//             } else {
//               img = SvgPicture.asset(
//                 "assets/accounts/name.svg",
//               );
//             }

//             return CircleAvatar(
//               radius: 35,
//               backgroundColor: Colors.white,
//               child: ClipOval(child: img),
//             );
//           }),

//           const SizedBox(width: 14),

//           Expanded(
//             child: Obx(
//               () => Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [

//                   Text(
//                     ctrl.fullName.value.isEmpty
//                         ? "Your Name"
//                         : ctrl.fullName.value,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),

//                   const SizedBox(height: 4),

//                   Text(
//                     ctrl.email.value,
//                     style: const TextStyle(
//                       color: Colors.white70,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           IconButton(
//             onPressed: () {
//               controller.pickProfileImage(ImageSource.gallery);
//             },
//             icon: const Icon(
//               Icons.camera_alt,
//               color: Colors.white,
//             ),
//           )
//         ],
//       ),
//     );
//   }

//   Widget _sectionTitle(String title) {
//     return Align(
//       alignment: Alignment.centerLeft,
//       child: Padding(
//         padding: const EdgeInsets.only(bottom: 10),
//         child: Text(
//           title,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 17,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _modernField({
//     required IconData icon,
//     required String title,
//     required String value,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//         padding: const EdgeInsets.all(16),

//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(18),
//           boxShadow: [
//             BoxShadow(
//               blurRadius: 10,
//               color: Colors.orange.withOpacity(.08),
//             )
//           ],
//         ),

//         child: Row(
//           children: [

//             Icon(icon, color: _kOrangeDark),

//             const SizedBox(width: 14),

//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [

//                   Text(
//                     title,
//                     style: const TextStyle(
//                       color: Colors.grey,
//                       fontSize: 12,
//                     ),
//                   ),

//                   Text(
//                     value.isEmpty ? "Tap to add" : value,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.w600,
//                     ),
//                   )
//                 ],
//               ),
//             ),

//             const Icon(Icons.chevron_right)
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _signatureBox(ManageAccountController ctrl) {
//     return Container(
//       height: 170,
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(22),
//       ),
//       child: Signature(
//         controller: ctrl.signatureController,
//         backgroundColor: Colors.transparent,
//       ),
//     );
//   }

//   void _editDialog(
//     BuildContext context,
//     String title,
//     RxString value,
//   ) {
//     final tc = TextEditingController(text: value.value);

//     Get.dialog(
//       AlertDialog(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20),
//         ),

//         title: Text("Edit $title"),

//         content: TextField(
//           controller: tc,
//         ),

//         actions: [

//           TextButton(
//             onPressed: () => Get.back(),
//             child: const Text("Cancel"),
//           ),

//           ElevatedButton(
//             onPressed: () {
//               value.value = tc.text.trim();
//               Get.back();
//             },
//             child: const Text("Save"),
//           )
//         ],
//       ),
//     );
//   }
// }