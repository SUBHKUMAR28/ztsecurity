// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:signature/signature.dart';
// import 'package:ZTSecurity/app/constants/app_colors.dart';
// import 'package:ZTSecurity/app/utils/common_bottom_button.dart';
// import 'package:ZTSecurity/modules/retailer/dashboard/dashboard_retailer.dart';
// import 'new_key_controller.dart';

// class NewKeyScreen extends StatelessWidget {
//   final String title;
//   final NewKeyEntry entry;

//   NewKeyScreen({super.key,required this.title,
//     required this.entry,});


//   String get _tag => entry.name; // unique per entry

//   NewKeyController get c => Get.find<NewKeyController>(tag: _tag);

//   final ScrollController _scrollController = ScrollController();

//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       canPop: false,
//       onPopInvoked: (didPop) async {
//         final ok = await c.confirmExitAndClear();
//         if (ok) {
//           Get.delete<NewKeyController>(tag: _tag, force: true); // ✅ important
//           Get.back();
//         }
//       },
//       child: Scaffold(
//         resizeToAvoidBottomInset: true, // ✅ IMPORTANT

//         backgroundColor: Colors.white,
//         body: SingleChildScrollView(
//           controller: _scrollController, // ✅

//           // padding: const EdgeInsets.fromLTRB(16, 50, 16, 350),
//           keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
//           padding: EdgeInsets.fromLTRB(
//             16,
//             50,
//             16,
//             MediaQuery.of(context).viewInsets.bottom + 350, // ✅ MAGIC
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _header(context),
//               const SizedBox(height: 16),
//               _basicDetails(context),
//               const SizedBox(height: 16),
//               // _buildSignatureBlock(context),
//               const SizedBox(height: 16),
//               _collapseHeader(),
//               Obx(() => c.showMore.value ? _expandedSection(context) : const SizedBox()),
//               _buildSignatureBlock(context),

//             ],
//           ),
//         ),

//         floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//         floatingActionButton: Obx(() {
//           final loading = c.isSubmitting.value;
//           final isDisabled = !c.agreeTerms.value || loading;

//           return CommonBottomButton(
//             title: loading ? "Submitting..." : "Submit",
//             showAgreement: true,
//             agreeRx: c.agreeTerms,
//             controllerTag: _tag, // ✅ IMPORTANT

//             // ✅ only button disable
//             isButtonDisabled: isDisabled,

//             onTap: () {
//               if (loading) return;

//               if (!c.agreeTerms.value) {
//                 Get.snackbar(
//                   "Required",
//                   "Please accept Terms & Conditions",
//                   snackPosition: SnackPosition.BOTTOM,
//                 );
//                 return;
//               }
//               // debugPrint("🔑 SUBMIT KEY BUTTON CLICKED");
//               // c.submitAddKey();

//               debugPrint("🔑 SUBMIT KEY BUTTON CLICKED");

//               if (entry == NewKeyEntry.running) {
//                 debugPrint("🏠 RUNNING KEY SUBMIT → Dashboard will show homeQR");
//               } else {
//                 debugPrint("🆕 NEW KEY SUBMIT → Dashboard will show qrCodeRecord");
//               }

//               c.submitAddKey();

//             },
//           );
//         }),

//       ),
//     );
//   }

//   Widget _scrollOnFocus({
//     required Widget child,
//   }) {
//     return Builder(
//       builder: (context) {
//         return Focus(
//           onFocusChange: (hasFocus) {
//             if (hasFocus) {
//               Future.delayed(const Duration(milliseconds: 300), () {
//                 Scrollable.ensureVisible(
//                   context,
//                   duration: const Duration(milliseconds: 300),
//                   curve: Curves.easeInOut,
//                   alignment: 0.2,
//                 );
//               });
//             }
//           },
//           child: child,
//         );
//       },
//     );
//   }

//   /// HEADER

//   Widget _header(BuildContext context) => Row(
//     children: [
//       _circleBtn(Icons.arrow_back, () async {
//         final ok = await c.confirmExitAndClear();
//         if (ok && context.mounted) {
//           Get.delete<NewKeyController>(tag: _tag, force: true); // ✅ important
//           Navigator.of(context).pop();
//         }
//       }),
//       const Spacer(),
//       Text(
//         title, // ✅ dynamic
//         style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//       ),
//       const Spacer(flex: 2),
//     ],
//   );
//   /// BASIC DETAILS
//   Widget _basicDetails(BuildContext context) => _card(
//     Column(
//       children: [
       
//         Obx(() {
//           final path = c.customerProductImagePath.value;
//           final hasImage = path.isNotEmpty;

//           return InkWell(
//             onTap: () => c.showImagePickOptions(context),
//             child: ListTile(
//               contentPadding: EdgeInsets.zero,
//               leading: hasImage
//                   ? ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.file(
//                   File(path),
//                   width: 48,
//                   height: 48,
//                   fit: BoxFit.cover,
//                 ),
//               )
//                   : const CircleAvatar(
//                 backgroundColor: Color(0xffEFF2FF),
//                 child: Icon(Icons.camera_alt_outlined,
//                     color: Color(0xff4F6BED)),
//               ),
//               title: const Text(
//                 "Customer + Product Image",
//                 style: TextStyle(fontWeight: FontWeight.w600),
//               ),
//               subtitle: Text(
//                 hasImage ? "Image selected" : "Upload photos",
//                 style: const TextStyle(color: Color(0xff4F6BED)),
//               ),
//               trailing: const Icon(Icons.chevron_right),
//             ),
//           );
//         }),

//         _scrollOnFocus(
//           child: _inputName("Customer Name", c.customerName),
//         ),
//         _scrollOnFocus(
//           child: Padding(
//             padding: const EdgeInsets.only(bottom: 6),
//             child: TextField(
//               controller: c.imei,
//               keyboardType: TextInputType.number,
//               inputFormatters: [
//                 FilteringTextInputFormatter.digitsOnly,
//                 LengthLimitingTextInputFormatter(15), // ✅ max 15
//               ],
//               decoration: InputDecoration(
//                 hintText: "IMEI Number",
//                 suffixIcon: IconButton(
//                   icon: const Icon(Icons.qr_code_scanner),
//                   onPressed: () {
//                     FocusScope.of(Get.context!).unfocus(); // ✅ keyboard close
//                     c.scanImei(); // ✅ open scanner
//                   },
//                 ),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//               ),
//             ),
//           ),
//         ),

//         _scrollOnFocus(
//           child: Padding(
//             padding: const EdgeInsets.only(bottom: 6),
//             child: TextField(
//               controller: c.imei2,
//               keyboardType: TextInputType.number,
//               inputFormatters: [
//                 FilteringTextInputFormatter.digitsOnly,
//                 LengthLimitingTextInputFormatter(15), // ✅ max 15
//               ],
//               decoration: InputDecoration(
//                 hintText: "IMEI Number 2 (Optional)",
//                 suffixIcon: IconButton(
//                   icon: const Icon(Icons.qr_code_scanner),
//                   onPressed: () {
//                     FocusScope.of(Get.context!).unfocus();
//                     c.scanImei2(); // 👇 new function
//                   },
//                 ),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//               ),
//             ),
//           ),
//         ),


//         _scrollOnFocus(
//           child: _inputNumber("Mobile Number",
//                c.mobile,
//               maxLength: 10,
//              digitsOnly: true,
//           ),
//         ),
//       ],
//     ),
//   );

//   Widget _aadharRow(BuildContext context) {
//     Widget card({
//       required String title,
//       required RxString pathRx,
//       required VoidCallback onTap,
//     }) {
//       return Obx(() {
//         final path = pathRx.value;
//         final has = path.isNotEmpty;

//         return InkWell(
//           onTap: onTap,
//           child: Container(
//             height: 92,
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(16),
//               border: Border.all(color: const Color(0xffCBD3EE)),
//               color: Colors.white,
//             ),
//             child: Row(
//               children: [
//                 // preview / plus icon
//                 Container(
//                   width: 56,
//                   height: 56,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(12),
//                     color: const Color(0xffEFF2FF),
//                   ),
//                   child: has
//                       ? ClipRRect(
//                     borderRadius: BorderRadius.circular(12),
//                     child: Image.file(
//                       File(path),
//                       fit: BoxFit.cover,
//                     ),
//                   )
//                       : const Icon(Icons.add, color: Color(0xff4F6BED), size: 28),
//                 ),
//                 const SizedBox(width: 10),

//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(title,
//                           style: const TextStyle(
//                               fontWeight: FontWeight.w600, fontSize: 13)),
//                       const SizedBox(height: 4),
//                       Text(
//                         has ? "Selected" : "Upload",
//                         style: const TextStyle(
//                           color: Color(0xff4F6BED),
//                           fontSize: 12,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 const Icon(Icons.chevron_right, size: 20),
//               ],
//             ),
//           ),
//         );
//       });
//     }

//     return Row(
//       children: [
//         Expanded(
//           child: card(
//             title: "Aadhaar Front",
//             pathRx: c.aadharFrontPath,
//             onTap: () => c.pickAadharImage(context, AadharSide.front),
//           ),
//         ),
//         const SizedBox(width: 4),
//         Expanded(
//           child: card(
//             title: "Aadhaar Back",
//             pathRx: c.aadharBackPath,
//             onTap: () => c.pickAadharImage(context, AadharSide.back),
//           ),
//         ),
//       ],
//     );
//   }

  

//   Widget _buildSignatureBlock(BuildContext context) {
//     return Obx(() {
//       final hasSign = c.hasSignature.value;

//       return Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// Title Row
//             Row(
//               children: [
//                 const Expanded(
//                   child: Text(
//                     'Customer Signature*',
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//                   ),
//                 ),
//                 if (hasSign)
//                   GestureDetector(
//                     onTap: () => c.resetSignature(),
//                     child: const Text(
//                       'Reset',
//                       style: TextStyle(
//                           color: Colors.red, fontWeight: FontWeight.w600),
//                     ),
//                   ),
//               ],
//             ),

//             const SizedBox(height: 6),

//             /// Tap to Sign OR Preview
//             GestureDetector(
//               onTap: () => _openSignatureDialog(context),
//               child: Container(
//                 height: 150,
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [Color(0xff2A4BA0), Color(0xff1E3C72)],
//                   ),
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: hasSign
//                     ? ClipRRect(
//                   borderRadius: BorderRadius.circular(16),
//                   child: Image.memory(
//                     c.signatureBytes!,
//                     fit: BoxFit.contain,
//                   ),
//                 )
//                     : Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: const [
//                     Icon(Icons.draw,
//                         color: Colors.white, size: 36),
//                     SizedBox(height: 8),
//                     Text(
//                       "Tap to Sign",
//                       style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600),
//                     ),
//                     SizedBox(height: 4),
//                     Text(
//                       "Digital signature pad will open",
//                       style: TextStyle(
//                           color: Colors.white70, fontSize: 12),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       );
//     });
//   }

//   void _openSignatureDialog(BuildContext context) {
//     final tempController = SignatureController(
//       penStrokeWidth: 3,
//       penColor: Colors.black,
//       exportBackgroundColor: Colors.white,
//     );

//     Get.dialog(
//       Dialog(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20),
//         ),
//         insetPadding: const EdgeInsets.symmetric(horizontal: 16),
//         child: Container(
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(20),
//             color: Colors.white,
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               /// Title
//               const Text(
//                 "✍️Add Signature",
//                 style: TextStyle(
//                     fontSize: 18, fontWeight: FontWeight.bold),
//               ),

//               const SizedBox(height: 6),

//               const Text(
//                 "Sign within the box below",
//                 style: TextStyle(color: Colors.grey),
//               ),

//               const SizedBox(height: 16),

//               /// Signature Box
//               Container(
//                 height: 180,
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade100,
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: Colors.grey.shade300),
//                 ),
//                 child: Signature(
//                   controller: tempController,
//                   backgroundColor: Colors.transparent,
//                 ),
//               ),

//               const SizedBox(height: 16),

//               /// Buttons Row
//               Row(
//                 children: [
//                   /// Cancel
//                   Expanded(
//                     child: OutlinedButton(
//                       onPressed: () => Get.back(),
//                       child: const Text("Cancel"),
//                     ),
//                   ),

//                   const SizedBox(width: 10),

//                   /// Reset
//                   Expanded(
//                     child: OutlinedButton(
//                       onPressed: () => tempController.clear(),
//                       child: const Text("Reset"),
//                     ),
//                   ),

//                   const SizedBox(width: 10),

//                   /// Save
//                   Expanded(
//                     child: ElevatedButton(
//                       onPressed: () async {
//                         if (tempController.isEmpty) {
//                           Get.snackbar(
//                             "Required",
//                             "Please add signature",
//                             snackPosition: SnackPosition.BOTTOM,
//                           );
//                           return;
//                         }

//                         final bytes =
//                         await tempController.toPngBytes();

//                         c.setSignature(bytes!);

//                         Get.back();
//                       },
//                       child: const Text("Save"),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//       barrierDismissible: false,
//     );
//   }
//   /// COLLAPSE HEADER
//   Widget _collapseHeader() => GestureDetector(
//     onTap: () => c.showMore.toggle(),
//     child: Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: const Color(0xffCBD3EE)),
//       ),
//       child: Row(
//         children: [
//           const Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text("Click to fill more details",
//                     style: TextStyle(
//                         color: Color(0xff243A8F),
//                         fontWeight: FontWeight.w600)),
//                 SizedBox(height: 4),
//                 Text("EMI, ECS & E-Mandate....",
//                     style: TextStyle(color: Color(0xff4F6BED))),
//               ],
//             ),
//           ),
//           Obx(() => Icon(
//               c.showMore.value
//                   ? Icons.keyboard_arrow_up
//                   : Icons.keyboard_arrow_down))
//         ],
//       ),
//     ),
//   );

//   /// EXPANDED CONTENT
//   Widget _expandedSection(BuildContext context) => Obx(() {
//     final hideAll = c.paymentType.value == PaymentType.withoutEmi;

//     return Column(
//       children: [
//         const SizedBox(height: 16),
//         paymentTypeCard(),

//         if (!hideAll) ...[
//           const SizedBox(height: 16),
//           _emiSection(),
//           const SizedBox(height: 16),
//           _loanDate(context),
//         ],
//       ],
//     );
//   });

//   /// PAYMENT TYPE
//   Widget paymentTypeCard() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color:AppColors.kCardBg,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: const [
//           BoxShadow(
//             color: Color(0x0F000000),
//             blurRadius: 12,
//             offset: Offset(0, 4),
//           )
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // TITLE
//           RichText(
//             text: const TextSpan(
//               text: "Payment Type ",
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black,
//               ),
//               children: [
//                 TextSpan(
//                   text: "(optional)",
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w400,
//                     color: Color(0xff64748B),
//                   ),
//                 )
//               ],
//             ),
//           ),

//           const SizedBox(height: 14),

//           /// RADIO ROW 1
//           Row(
//             children: [
//               _radioItem("With EMI", PaymentType.emi),
//               const SizedBox(width: 20),
//               _radioItem("Without EMI", PaymentType.withoutEmi),
//             ],
//           ),

//           const SizedBox(height: 6),

//           /// RADIO ROW 2
//           Row(
//             children: [
//               _radioItem("ECS", PaymentType.ecs),
//               const SizedBox(width: 20),
//               _radioItem("E-Mandate", PaymentType.eMandate),
//             ],
//           ),

//           const SizedBox(height: 16),

          
//           Obx(() {
//             final hideAll = c.paymentType.value == PaymentType.withoutEmi;
//             if (hideAll) return const SizedBox.shrink();

//             return Row(
//               children: [
//                 Expanded(
//                   child: _scrollOnFocus(
//                     child: _amountField("Product Price", c.productPrice),
//                   ),
//                 ),
//                 const SizedBox(width: 10),

//                 Expanded(
//                   child: _scrollOnFocus(
//                     child: _amountField("Down Payment", c.downPayment),
//                   ),
//                 ),
//                 const SizedBox(width: 10),

//                 Expanded(
//                   child: _scrollOnFocus(
//                     child: _amountField("Balance Payment", c.balancePayment),
//                   ),
//                 ),
//               ],
//             );
//           }),

//         ],
//       ),
//     );
//   }

//   Widget _radioItem(String text, PaymentType type) {
//     return GestureDetector(
//       onTap: () => c.paymentType.value = type,
//       child: Obx(() {
//         final selected = c.paymentType.value == type;

//         return Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               width: 20,
//               height: 20,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 border: Border.all(
//                   color: selected ? AppColors.kPrimaryBlue : AppColors.kBorder,
//                   width: 2,
//                 ),
//               ),
//               child: selected
//                   ? Center(
//                 child: Container(
//                   width: 10,
//                   height: 10,
//                   decoration: const BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: AppColors.kPrimaryBlue,
//                   ),
//                 ),
//               )
//                   : null,
//             ),
//             const SizedBox(width: 8),
//             Text(
//               text,
//               style: const TextStyle(
//                 fontSize: 14,
//                 color: AppColors.kPrimaryBlue,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         );
//       }),
//     );
//   }

//   Widget _amountField(String hint, TextEditingController controller) {
//     return TextField(
//       controller: controller,
//       keyboardType: TextInputType.number,
//       style: const TextStyle(fontSize: 12),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: const TextStyle(
//           fontSize: 10,
//           color: AppColors.kHint,
//         ),
//         contentPadding:
//         const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(14),
//           borderSide: const BorderSide(color: AppColors.kBorder),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(14),
//           borderSide: const BorderSide(color: AppColors.kPrimaryBlue),
//         ),
//       ),
//     );
//   }

//   /// EMI
//   Widget _emiSection() => _card(
//     Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "EMI Payment (optional)",
//           style: TextStyle(fontWeight: FontWeight.w600),
//         ),
//         const SizedBox(height: 6),

//         _emiTabs(),
//         const SizedBox(height: 6),

//         Row(
//           children: [
//             Expanded(
//               child: _scrollOnFocus(
//                 child: _miniInput("No. of Months", c.months),
//               ),
//             ),
//             const SizedBox(width: 8),

//             Expanded(
//               child: _scrollOnFocus(
//                 child: _miniInput("Interest Rate (%)", c.interest),
//               ),
//             ),
//           ],
//         ),

//         const SizedBox(height: 6),

//         _input("Monthly EMI Amount", c.monthlyEmi),
//       ],
//     ),
//   );
//   /// DATE
//   Widget _loanDate(BuildContext context) => _card(
//     Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text("Loan Start Date",
//             style: TextStyle(fontWeight: FontWeight.w600)),
//         const SizedBox(height: 6),
//         Obx(() => TextField(
//           readOnly: true,
//           onTap: () => c.pickDate(context),
//           decoration: InputDecoration(
//             hintText: c.loanStartDate.value.isEmpty
//                 ? "MM/DD/YYYY"
//                 : c.loanStartDate.value,
//             suffixIcon: const Icon(Icons.calendar_today),
//             border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(16)),
//           ),
//         ))
//       ],
//     ),
//   );

//   Widget _emiTabs() => Obx(() => Row(
//     children: EmiCycle.values.map((e) {
//       final active = c.emiCycle.value == e;
//       return Expanded(
//         child: GestureDetector(
//           onTap: () => c.emiCycle.value = e,
//           child: Container(
//             padding: const EdgeInsets.symmetric(vertical: 10),
//             decoration: BoxDecoration(
//               color: active ? const Color(0xff4F6BED) : Colors.transparent,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: const Color(0xffCBD3EE)),
//             ),
//             child: Center(
//                 child: Text(
//                   e.name.capitalize!,
//                   style: TextStyle(
//                       color: active ? Colors.white : Colors.black),
//                 )),
//           ),
//         ),
//       );
//     }).toList(),
//   ));

//   Widget _miniInput(String hint, TextEditingController c) {
//     return TextField(
//       controller: c,
//       keyboardType: TextInputType.number,
//       decoration: InputDecoration(
//         hintText: hint,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(16),
//         ),
//       ),
//     );
//   }

//   Widget _inputName(String hint, TextEditingController c, {IconData? suffix}) =>
//       _scrollOnFocus(
//         child: Padding(
//           padding: const EdgeInsets.only(bottom: 6),
//           child: TextField(
//             controller: c,
//             keyboardType: TextInputType.name,
//             decoration: InputDecoration(
//               hintText: hint,
//               suffixIcon: suffix != null ? Icon(suffix) : null,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//             ),
//           ),
//         ),
//       );

//   Widget _inputNumber(
//       String hint,
//       TextEditingController c, {
//         IconData? suffix,
//         int? maxLength, // ✅ NEW
//         bool digitsOnly = false, // ✅ NEW
//       }) =>
//       _scrollOnFocus(
//         child: Padding(
//           padding: const EdgeInsets.only(bottom: 6),
//           child: TextField(
//             controller: c,
//             keyboardType: TextInputType.number,
//             inputFormatters: [
//               if (digitsOnly) FilteringTextInputFormatter.digitsOnly,
//               if (maxLength != null)
//                 LengthLimitingTextInputFormatter(maxLength),
//             ],
//             decoration: InputDecoration(
//               hintText: hint,
//               suffixIcon: suffix != null ? Icon(suffix) : null,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//             ),
//           ),
//         ),
//       );
//   Widget _input(String hint, TextEditingController c, {IconData? suffix}) =>
//       _scrollOnFocus(
//         child: Padding(
//           padding: const EdgeInsets.only(bottom: 6),
//           child: TextField(
//             controller: c,
//             keyboardType: TextInputType.number,
//             decoration: InputDecoration(
//               hintText: hint,
//               suffixIcon: suffix != null ? Icon(suffix) : null,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//             ),
//           ),
//         ),
//       );


//   Widget _loanProviderDropdown() => Padding(
//     padding: const EdgeInsets.only(bottom: 6),
//     child: Obx(() {
//       return DropdownButtonFormField<String>(
//         value: c.selectedLoanProvider.value, // null => hint show
//         items: c.loanProviders
//             .map((e) => DropdownMenuItem<String>(
//           value: e,
//           child: Text(
//             e,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ))
//             .toList(),
//         onChanged: c.setLoanProvider,
//         isExpanded: true,
//         decoration: InputDecoration(
//           hintText: "Loan Provider",
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//         ),
//       );
//     }),
//   );

//   Widget _card(Widget child) => Container(
//     padding: const EdgeInsets.all(16),
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(20),
//       boxShadow: const [
//         BoxShadow(
//             color: Color(0x11000000),
//             blurRadius: 10,
//             offset: Offset(0, 4))
//       ],
//     ),
//     child: child,
//   );

//   Widget _circleBtn(IconData i, VoidCallback onTap) => GestureDetector(
//     onTap: onTap,
//     child: Container(
//       padding: const EdgeInsets.all(10),
//       decoration: const BoxDecoration(
//         color: Color(0xffF2F4FA),
//         shape: BoxShape.circle,
//       ),
//       child: Icon(i, size: 18),
//     ),
//   );
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:signature/signature.dart';
import 'package:ZTSecurity/app/constants/app_colors.dart';
import 'package:ZTSecurity/app/utils/common_bottom_button.dart';
import 'package:ZTSecurity/modules/retailer/dashboard/dashboard_retailer.dart';
import 'new_key_controller.dart';

// ── Theme constants ──────────────────────────────────────────
const _kBg      = Color(0xFFFFFDE7);   // halka bhagwa/cream background
const _kPrimary = Color(0xFF7B1F4B);   // dark maroon (photo jaisa)
const _kBorder  = Color(0xFFFFB74D);   // golden orange border (photo jaisa)
const _kHint    = Color(0xFFAAAAAA);
const _kWhite   = Colors.white;
// ─────────────────────────────────────────────────────────────

class NewKeyScreen extends StatelessWidget {
  final String title;
  final NewKeyEntry entry;

  NewKeyScreen({
    super.key,
    required this.title,
    required this.entry,
  });

  String get _tag => entry.name;
  NewKeyController get c => Get.find<NewKeyController>(tag: _tag);
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        final ok = await c.confirmExitAndClear();
        if (ok) {
          Get.delete<NewKeyController>(tag: _tag, force: true);
          Get.back();
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: _kBg,
        body: SingleChildScrollView(
          controller: _scrollController,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          // padding: EdgeInsets.fromLTRB(
          //   16,
          //   50,
          //   16,
          //   MediaQuery.of(context).viewInsets.bottom + 350,
          // ),
          padding: EdgeInsets.fromLTRB(
  16,
  50,
  16,
  MediaQuery.of(context).viewInsets.bottom + 20,
),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ──
              _header(context),
              const SizedBox(height: 24),

              // ── Customer + Product Image — ORIGINAL CODE UNCHANGED ──
              _originalImagePicker(context),
              const SizedBox(height: 20),

              // ── Customer Name ──
              _field(
                hint: "Customer Name",
                controller: c.customerName,
                keyboardType: TextInputType.name,
                suffix: Icons.mic_none_rounded,
              ),

              // ── Phone Number ──
              _field(
                hint: "Phone Number",
                controller: c.mobile,
                keyboardType: TextInputType.phone,
                suffix: Icons.phone_outlined,
                digitsOnly: true,
                maxLength: 10,
              ),

              // ── IMEI Number 1 ──
              _imeiField(
                hint: "IMEI Number 1",
                controller: c.imei,
                onScan: () {
                  FocusScope.of(Get.context!).unfocus();
                  c.scanImei();
                },
              ),

              // ── IMEI Number 2 (Optional) ──
              _imeiField(
                hint: "IMEI Number 2 (Optional)",
                controller: c.imei2,
                onScan: () {
                  FocusScope.of(Get.context!).unfocus();
                  c.scanImei2();
                },
              ),

              // ── Finance Name Dropdown ──
              // _loanProviderDropdown(),
              _financeSectionDropdown(context),

              // ── Total Amount + Down Payment ──
              // Row(
              //   children: [
              //     Expanded(
              //       child: _amountField("Total Amount", c.productPrice),
              //     ),
              //     const SizedBox(width: 12),
              //     Expanded(
              //       child: _amountField("Down Payment", c.downPayment),
              //     ),
              //   ],
              // ),
              // const SizedBox(height: 6),

              // // ── EMI Number + EMI Amount ──
              // Row(
              //   children: [
              //     Expanded(
              //       child: _dropdownFieldEmi(),
              //     ),
              //     const SizedBox(width: 12),
              //     Expanded(
              //       child: _amountField("EMI Amount", c.monthlyEmi),
              //     ),
              //   ],
              // ),
              // const SizedBox(height: 6),

              // ── EMI Date + Loan No ──
              // Row(
              //   children: [
              //     Expanded(
              //       child: _emiDateField(context),
              //     ),
              //     const SizedBox(width: 12),
              //     Expanded(
              //       child: _field(
              //         hint: "Loan No",
              //         controller: c.months,
              //         keyboardType: TextInputType.text,
              //         suffix: Icons.file_copy_outlined,
              //       ),
              //     ),
              //   ],
              // ),
              // const SizedBox(height: 6),

              // ── Notes ──
              // _field(
              //   hint: "Add Your Notes",
              //   controller: c.interest,
              //   keyboardType: TextInputType.text,
              //   suffix: Icons.edit_note_rounded,
              //   maxLines: 1,
              // ),
              const SizedBox(height: 16),                                                                    
              

              // ── Document Upload — 3 boxes ──
              _documentRow(context),
              const SizedBox(height: 20),

              // ── Customer Signature ──
              _signatureButton(context),
              const SizedBox(height: 20),
              Obx(() {
  final loading = c.isSubmitting.value;

  return SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
       backgroundColor: const Color(0xFFFF6F00),
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      onPressed: loading
          ? null
          : () {
              c.submitAddKey();
            },
      child: Text(
        loading ? "Submitting..." : "Submit",
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}),

const SizedBox(height: 20),
            ],
          ),
        ),

        // ── Submit Button ──
        // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
  //       floatingActionButton: Obx(() {
  //         final loading = c.isSubmitting.value;
  //         final isDisabled = !c.agreeTerms.value || loading;

  //         return CommonBottomButton(
  //           title: loading ? "Submitting..." : "Submit",
  //           showAgreement: true,
  //           agreeRx: c.agreeTerms,
  //           controllerTag: _tag,
  //           isButtonDisabled: isDisabled,
  //           onTap: () {
  //             if (loading) return;
  //             if (!c.agreeTerms.value) {
  //               Get.snackbar(
  //                 "Required",
  //                 "Please accept Terms & Conditions",
  //                 snackPosition: SnackPosition.BOTTOM,
  //               );
  //               return;
  //             }
  //             debugPrint("🔑 SUBMIT KEY BUTTON CLICKED");
  //             if (entry == NewKeyEntry.running) {
  //               debugPrint("🏠 RUNNING KEY SUBMIT → Dashboard will show homeQR");
  //             } else {
  //               debugPrint("🆕 NEW KEY SUBMIT → Dashboard will show qrCodeRecord");
  //             }
  //             c.submitAddKey();
  //           },
  //         );
  //       }),
  //     ),
  //   );
  // }

  // ─────────────────────────────────────────
  //  HEADER
  // ─────────────────────────────────────────
  
      ),
    );
  }
  Widget _header(BuildContext context) => Row(
        children: [
          GestureDetector(
            onTap: () async {
              final ok = await c.confirmExitAndClear();
              if (ok && context.mounted) {
                Get.delete<NewKeyController>(tag: _tag, force: true);
                Navigator.of(context).pop();
              }
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: _kWhite,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back, color: _kPrimary, size: 20),
            ),
          ),
          const SizedBox(width: 14),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ],
      );

  // ─────────────────────────────────────────
  //  ORIGINAL IMAGE PICKER — CODE SE BILKUL SAME
  // ─────────────────────────────────────────
  Widget _originalImagePicker(BuildContext context) {
    return Obx(() {
      final path = c.customerProductImagePath.value;
      final hasImage = path.isNotEmpty;

      return InkWell(
        onTap: () => c.showImagePickOptions(context),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: hasImage
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.file(
                    File(path),
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                  ),
                )
              : const CircleAvatar(
                  // backgroundColor: Color(0xffEFF2FF),
                  backgroundColor: const Color(0xFFFF6F00),
                  child: Icon(Icons.camera_alt_outlined,
                      color: Color.fromARGB(255, 243, 244, 245)),
                ),
          title: const Text(
            "Upload Photos",
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          // subtitle: Text(
          //   hasImage ? "Image selected" : " ",
          //   style: const TextStyle(color: Color(0xff4F6BED)),
          // ),
          trailing: const Icon(Icons.chevron_right),
        ),
      );
    });
  }

  // ─────────────────────────────────────────
  //  STYLED FIELD — photo jaisa golden border
  // ─────────────────────────────────────────
  Widget _field({
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    IconData? suffix,
    int? maxLength,
    bool digitsOnly = false,
    int maxLines = 1,
  }) {
    return _scrollOnFocus(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          inputFormatters: [
            if (digitsOnly) FilteringTextInputFormatter.digitsOnly,
            if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
          ],
          style: const TextStyle(fontSize: 14, color: Colors.black87),
          decoration: _deco(hint, suffix: suffix),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  IMEI FIELD — scanner button same as original
  // ─────────────────────────────────────────
  Widget _imeiField({
    required String hint,
    required TextEditingController controller,
    required VoidCallback onScan,
  }) {
    return _scrollOnFocus(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(15),
          ],
          style: const TextStyle(fontSize: 14, color: Colors.black87),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: _kHint, fontSize: 14),
            filled: true,
            fillColor: _kWhite,
            suffixIcon: IconButton(
              icon: const Icon(Icons.qr_code_scanner, color: _kPrimary),
              onPressed: onScan,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: _kBorder, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: _kPrimary, width: 1.8),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  AMOUNT FIELD — rupee icon suffix (photo jaisa)
  // ─────────────────────────────────────────
  Widget _amountField(String hint, TextEditingController controller) {
    return _scrollOnFocus(
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        style: const TextStyle(fontSize: 14, color: Colors.black87),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: _kHint, fontSize: 13),
          filled: true,
          fillColor: _kWhite,
          suffixIcon: const Icon(Icons.currency_rupee,
              size: 18, color: _kPrimary),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: _kBorder, width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: _kPrimary, width: 1.8),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  FINANCE NAME DROPDOWN
  // ─────────────────────────────────────────
  // Widget _loanProviderDropdown() => Padding(
  //       padding: const EdgeInsets.only(bottom: 6),
  //       child: Obx(() {
  //         return DropdownButtonFormField<String>(
  //           value: c.selectedLoanProvider.value,
  //           items: c.loanProviders
  //               .map((e) => DropdownMenuItem<String>(
  //                     value: e,
  //                     child: Text(e, overflow: TextOverflow.ellipsis),
  //                   ))
  //               .toList(),
  //           onChanged: c.setLoanProvider,
  //           isExpanded: true,
  //           style: const TextStyle(fontSize: 14, color: Colors.black87),
  //           decoration: _deco("Enter Finance Name"),
  //         );
  //       }),
  //     );
Widget _loanProviderDropdown() => Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Obx(() {
        final items = c.loanProviders.toSet().toList();

        return DropdownButtonFormField<String>(
          value: _safeDropdownValue(
            c.selectedLoanProvider.value,
            items,
          ),
          hint: const Text("Enter Finance Name"),
          items: items
              .map((e) => DropdownMenuItem<String>(
                    value: e,
                    child: Text(e, overflow: TextOverflow.ellipsis),
                  ))
              .toList(),
          onChanged: c.setLoanProvider,
          isExpanded: true,
          style: const TextStyle(fontSize: 14, color: Colors.black87),
          decoration: _deco("Enter Finance Name"),
        );
      }),
    );
String? _safeDropdownValue(String? value, List<String> items) {
  if (value == null) return null;

  final v = value.trim();

  if (v.isEmpty || v == "-") {
    return null;
  }

  return items.contains(v) ? v : null;
}
  // ─────────────────────────────────────────
  //  EMI NUMBER DROPDOWN (photo jaisa)
  // ─────────────────────────────────────────
  Widget _dropdownFieldEmi() {
    return Obx(() => DropdownButtonFormField<EmiCycle>(
          value: c.emiCycle.value,
          items: EmiCycle.values
              .map((e) => DropdownMenuItem(
                    value: e,
                    child: Text(e.name.capitalize!),
                  ))
              .toList(),
          onChanged: (val) {
            if (val != null) c.emiCycle.value = val;
          },
          style: const TextStyle(fontSize: 14, color: Colors.black87),
          decoration: _deco("EMI Number"),
        ));
  }

  // ─────────────────────────────────────────
  //  EMI DATE FIELD (photo jaisa calendar icon)
  // ─────────────────────────────────────────
  Widget _emiDateField(BuildContext context) {
    return Obx(() => TextField(
          readOnly: true,
          onTap: () => c.pickDate(context),
          style: const TextStyle(fontSize: 14, color: Colors.black87),
          decoration: InputDecoration(
            hintText: c.loanStartDate.value.isEmpty
                ? "EMI Date"
                : c.loanStartDate.value,
            hintStyle: const TextStyle(color: _kHint, fontSize: 13),
            filled: true,
            fillColor: _kWhite,
            suffixIcon: const Icon(Icons.calendar_month_outlined,
                color: _kPrimary, size: 20),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: _kBorder, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: _kPrimary, width: 1.8),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          ),
        ));
  }

  // ─────────────────────────────────────────
  //  DOCUMENT ROW — 3 folder boxes (photo jaisa)
  // ─────────────────────────────────────────
  Widget _documentRow(BuildContext context) {
    return Row(
      children: [
        // Expanded(
        //     child: _docBox("Document", c.aadharFrontPath,
        //         () => c.pickAadharImage(context, AadharSide.front))),
        const SizedBox(width: 10),
        Expanded(
            child: _docBox("Front ID", c.aadharFrontPath,
                () => c.pickAadharImage(context, AadharSide.front))),
        const SizedBox(width: 10),
        Expanded(
            child: _docBox("Back ID", c.aadharBackPath,
                () => c.pickAadharImage(context, AadharSide.back))),
      ],
    );
  }

  Widget _docBox(String label, RxString pathRx, VoidCallback onTap) {
    return Obx(() {
      final path = pathRx.value;
      final has = path.isNotEmpty;

      return GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              height: 76,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFF8E8F0),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _kBorder, width: 1.5),
              ),
              child: Center(
                child: has
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.file(File(path),
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.folder_open_rounded,
                              color: _kPrimary, size: 30),
                          SizedBox(height: 4),
                          Icon(Icons.add, color: _kPrimary, size: 16),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 6),
            Text(label,
                style: const TextStyle(
                  color: _kPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                )),
          ],
        ),
      );
    });
  }

  // ─────────────────────────────────────────
  //  SIGNATURE BUTTON (photo jaisa outlined button)
  // ─────────────────────────────────────────
  Widget _signatureButton(BuildContext context) {
    return Obx(() {
      final hasSign = c.hasSignature.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => _openSignatureDialog(context),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                color: _kWhite,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _kBorder, width: 1.5),
              ),
              child: hasSign
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.memory(
                        c.signatureBytes!,
                        height: 60,
                        fit: BoxFit.contain,
                      ),
                    )
                  : const Center(
                      child: Text(
                        "Customer Signature",
                        style: TextStyle(
                          color: _kPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
            ),
          ),
          if (hasSign)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => c.resetSignature(),
                child: const Text("Reset",
                    style: TextStyle(color: Colors.red)),
              ),
            ),
        ],
      );
    });
  }

  void _openSignatureDialog(BuildContext context) {
    final tempController = SignatureController(
      penStrokeWidth: 3,
      penColor: Colors.black,
      exportBackgroundColor: Colors.white,
    );

    Get.dialog(
      Dialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        insetPadding: const EdgeInsets.symmetric(horizontal: 16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("✍️ Add Signature",
                  style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text("Sign within the box below",
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 16),
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Signature(
                  controller: tempController,
                  backgroundColor: Colors.transparent,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      child: const Text("Cancel"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => tempController.clear(),
                      child: const Text("Reset"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: _kPrimary),
                      onPressed: () async {
                        if (tempController.isEmpty) {
                          Get.snackbar("Required", "Please add signature",
                              snackPosition: SnackPosition.BOTTOM);
                          return;
                        }
                        final bytes =
                            await tempController.toPngBytes();
                        c.setSignature(bytes!);
                        Get.back();
                      },
                      child: const Text("Save",
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  // ─────────────────────────────────────────
  //  HELPERS
  // ─────────────────────────────────────────
  InputDecoration _deco(String hint, {IconData? suffix}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: _kHint, fontSize: 14),
      filled: true,
      fillColor: _kWhite,
      suffixIcon:
          suffix != null ? Icon(suffix, color: _kPrimary, size: 22) : null,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: _kBorder, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: _kPrimary, width: 1.8),
      ),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  Widget _scrollOnFocus({required Widget child}) {
    return Builder(
      builder: (context) {
        return Focus(
          onFocusChange: (hasFocus) {
            if (hasFocus) {
              Future.delayed(const Duration(milliseconds: 300), () {
                Scrollable.ensureVisible(
                  context,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  alignment: 0.2,
                );
              });
            }
          },
          child: child,
        );
      },
    );
  }
  Widget _financeSectionDropdown(BuildContext context) {
  return Theme(
    data: ThemeData().copyWith(
      dividerColor: Colors.transparent,
    ),
    child: Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: _kWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _kBorder,
          width: 1.5,
        ),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 4,
        ),
        iconColor: _kPrimary,
        collapsedIconColor: _kPrimary,

        title: const Text(
          "Finance Details",
          style: TextStyle(
            color: _kPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),

        childrenPadding: const EdgeInsets.all(12),

        children: [

          _loanProviderDropdown(),

          Row(
            children: [
              Expanded(
                child: _amountField(
                  "Total Amount",
                  c.productPrice,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _amountField(
                  "Down Payment",
                  c.downPayment,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: _dropdownFieldEmi(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _amountField(
                  "EMI Amount",
                  c.monthlyEmi,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: _emiDateField(context),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _field(
                  hint: "Loan No",
                  controller: c.months,
                  keyboardType: TextInputType.text,
                  suffix: Icons.file_copy_outlined,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),
        ],
      ),
    ),
  );
}
}