import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:signature/signature.dart';
import 'package:ZTSecurity/app/constants/app_colors.dart';
import 'package:ZTSecurity/app/utils/common_bottom_button.dart';
import 'package:ZTSecurity/modules/retailer/Add_new_key/new_key_controller.dart';
import 'package:ZTSecurity/modules/retailer/dashboard/dashboard_retailer.dart';
import 'edit_key_controller.dart';

// class EditKeyScreen extends StatelessWidget {
//   final String title;
//   final NewKeyEntry entry;
//   final String keyId;
//   final String deviceId;

//   EditKeyScreen({
//     super.key,
//     required this.title,
//     required this.entry,
//     required this.keyId,
//     required this.deviceId,
//   });

//   String get _tag => "edit_${entry.name}_$keyId";
//   EditKeyController get c => Get.find<EditKeyController>(tag: _tag);

//   final ScrollController _scrollController = ScrollController();

//   @override
//   Widget build(BuildContext context) {
//     if (!Get.isRegistered<EditKeyController>(tag: _tag)) {
//       Get.put(
//         EditKeyController(entry: entry, keyId: keyId, deviceId: deviceId),
//         tag: _tag,
//       );
//     }

//     return PopScope(
//       canPop: false,
//       onPopInvoked: (_) async {
//         final ok = await c.confirmExitAndClear();
//         if (ok) {
//           Get.delete<EditKeyController>(tag: _tag, force: true);
//           Get.back();
//         }
//       },
//       child: Scaffold(
//         resizeToAvoidBottomInset: true,
//         backgroundColor: Colors.white,
//         body: Obx(() {
//           if (c.isLoading.value) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           return SingleChildScrollView(
//             controller: _scrollController,
//             keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
//             padding: EdgeInsets.fromLTRB(
//               16,
//               50,
//               16,
//               MediaQuery.of(context).viewInsets.bottom + 350,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _header(context),
//                 const SizedBox(height: 16),

//                 _basicDetails(context),
//                 const SizedBox(height: 16),

//                 _buildSignatureBlock(),
//                 const SizedBox(height: 16),

//                 // ✅ always visible + clickable
//                 _collapseHeader(),

//                 Obx(() => c.showMore.value ? _expandedSection(context) : const SizedBox()),
//               ],
//             ),
//           );
//         }),

//         floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//         floatingActionButton: Obx(() {
//           final loading = c.isUpdating.value;
//           return CommonBottomButtonUpdate(
//             title: loading ? "Updating..." : "Update",
//             showAgreement: false,
//             onTap: () => c.updateCustomer(),
//           );
//         }),
//       ),
//     );
//   }

//   Widget _scrollOnFocus({required Widget child}) {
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

//   Widget _header(BuildContext context) => Row(
//     children: [
//       _circleBtn(Icons.arrow_back, () async {
//         final ok = await c.confirmExitAndClear();
//         if (ok && context.mounted) {
//           Get.delete<EditKeyController>(tag: _tag, force: true);
//           Navigator.of(context).pop();
//         }
//       }),
//       const Spacer(),
//       Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
//       const Spacer(flex: 2),
//     ],
//   );

//   Widget _basicDetails(BuildContext context) => _card(
//     Column(
//       children: [
//         Obx(() {
//           final localPath = c.customerProductImagePath.value;
//           final hasLocal = localPath.isNotEmpty;
//           final url = c.existingProductImageUrl.value;

//           return InkWell(
//             onTap: () => c.showImagePickOptions(context),
//             child: ListTile(
//               contentPadding: EdgeInsets.zero,
//               leading: hasLocal
//                   ? ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.file(
//                   File(localPath),
//                   width: 48,
//                   height: 48,
//                   fit: BoxFit.cover,
//                 ),
//               )
//                   : (url.isNotEmpty
//                   ? ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.network(
//                   url,
//                   width: 48,
//                   height: 48,
//                   fit: BoxFit.cover,
//                 ),
//               )
//                   : const CircleAvatar(
//                 backgroundColor: Color(0xffEFF2FF),
//                 child: Icon(Icons.camera_alt_outlined, color: Color(0xff4F6BED)),
//               )),
//               title: const Text("Customer + Product Image", style: TextStyle(fontWeight: FontWeight.w600)),
//               subtitle: Text(
//                 hasLocal ? "New image selected" : (url.isNotEmpty ? "Existing image" : "Upload photos"),
//                 style: const TextStyle(color: Color(0xff4F6BED)),
//               ),
//               trailing: const Icon(Icons.chevron_right),
//             ),
//           );
//         }),

//         _scrollOnFocus(child: _inputName("Customer Name", c.customerName)),
//         _scrollOnFocus(child: _input("Mobile Number", c.mobile)),


//         _scrollOnFocus(
//           child: Padding(
//             padding: const EdgeInsets.only(bottom: 12),
//             child: TextField(
//               controller: c.imei,
//               readOnly: true, // ❌ NOT EDITABLE
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(
//                 hintText: "IMEI 1",
//                 filled: true,
//                 fillColor: Colors.grey.shade100,

//                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
//               ),
//             ),
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.only(bottom: 12),
//           child: TextField(
//             controller: c.imei2,
//             readOnly: true, // ❌ NOT EDITABLE
//             decoration: InputDecoration(
//               hintText: "IMEI 2",
//               filled: true,
//               fillColor: Colors.grey.shade100,
//               border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),


//             ),
//           ),
//         ),


//         _loanProviderDropdown(),
//         // _scrollOnFocus(child: _inputName("Brand/Model", c.brandModel)),

//         // ✅ show existing signature url info (optional)
//         Obx(() {
//           final sig = c.existingSignatureUrl.value;
//           if (sig.isEmpty) return const SizedBox.shrink();
//           return Padding(
//             padding: const EdgeInsets.only(top: 8),
//             child: Row(
//               children: const [
//                 Icon(Icons.verified, size: 16, color: Colors.green),
//                 SizedBox(width: 6),
//                 Text("Existing signature available", style: TextStyle(fontSize: 12)),
//               ],
//             ),
//           );
//         }),
//       ],
//     ),
//   );

  

//   Widget _buildSignatureBlock() {
//     return Obx(() {
//       final isEditing = c.isSignatureEditing.value;
//       final existingUrl = c.existingSignatureUrl.value;

//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               const Expanded(
//                 child: Text(
//                   "Customer Signature",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//                 ),
//               ),

//               /// 🔥 EDIT BUTTON
//               if (!isEditing)
//                 GestureDetector(
//                   onTap: () {
//                     c.startEditingSignature();
//                   },
//                   child: const Text(
//                     "Edit",
//                     style: TextStyle(
//                       color: Colors.blue,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),

//               /// 🔥 RESET BUTTON (only when editing)
//               if (isEditing)
//                 GestureDetector(
//                   onTap: () => c.resetSignature(),
//                   child: const Text(
//                     "Reset",
//                     style: TextStyle(
//                       color: Colors.red,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//             ],
//           ),

//           const SizedBox(height: 10),

//           /// ✅ SHOW EXISTING SIGNATURE
//           if (!isEditing && existingUrl.isNotEmpty)
//             ClipRRect(
//               borderRadius: BorderRadius.circular(12),
//               child: Image.network(
//                 existingUrl,
//                 height: 150,
//                 width: double.infinity,
//                 fit: BoxFit.contain,
//               ),
//             )

//           /// ✅ SHOW EMPTY MESSAGE
//           else if (!isEditing && existingUrl.isEmpty)
//             Container(
//               height: 150,
//               alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: Colors.grey.shade300),
//               ),
//               child: const Text("No signature available"),
//             )

//           /// ✅ SHOW SIGNATURE PAD
//           else
//             Container(
//               height: 150,
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(14),
//                 border: Border.all(color: Colors.grey.shade200),
//               ),
//               child: Signature(
//                 controller: c.signatureController,
//                 backgroundColor: Colors.white,
//               ),
//             ),
//         ],
//       );
//     });
//   }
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
//                 Text("Click to edit more details",
//                     style: TextStyle(color: Color(0xff243A8F), fontWeight: FontWeight.w600)),
//                 SizedBox(height: 4),
//                 Text("EMI, ECS & E-Mandate....", style: TextStyle(color: Color(0xff4F6BED))),
//               ],
//             ),
//           ),
//           Obx(() => Icon(c.showMore.value ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down))
//         ],
//       ),
//     ),
//   );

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

//   Widget paymentTypeCard() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppColors.kCardBg,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: const [BoxShadow(color: Color(0x0F000000), blurRadius: 12, offset: Offset(0, 4))],
//       ),
//       child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//         const Text("Payment Type (optional)", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//         const SizedBox(height: 14),

//         Row(
//           children: [
//             _radioItem("EMI", PaymentType.emi),
//             const SizedBox(width: 16),
//             _radioItem("Without EMI", PaymentType.withoutEmi),
//           ],
//         ),
//         const SizedBox(height: 12),
//         Row(
//           children: [
//             _radioItem("ECS", PaymentType.ecs),
//             const SizedBox(width: 16),
//             _radioItem("E-Mandate", PaymentType.eMandate),
//           ],
//         ),
//         const SizedBox(height: 16),

//         Obx(() {
//           final hideAll = c.paymentType.value == PaymentType.withoutEmi;
//           if (hideAll) return const SizedBox.shrink();

//           return Row(
//             children: [
//               Expanded(child: _scrollOnFocus(child: _amountField("Product Price", c.productPrice))),
//               const SizedBox(width: 10),
//               Expanded(child: _scrollOnFocus(child: _amountField("Down Payment", c.downPayment))),
//               const SizedBox(width: 10),
//               Expanded(child: _scrollOnFocus(child: _amountField("Balance Payment", c.balancePayment))),
//             ],
//           );
//         }),
//       ]),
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
//                   decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.kPrimaryBlue),
//                 ),
//               )
//                   : null,
//             ),
//             const SizedBox(width: 8),
//             Text(text, style: const TextStyle(fontSize: 14, color: AppColors.kPrimaryBlue, fontWeight: FontWeight.w500)),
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
//         hintStyle: const TextStyle(fontSize: 10, color: AppColors.kHint),
//         contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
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

//   Widget _emiSection() => _card(
//     Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//       const Text("EMI Details", style: TextStyle(fontWeight: FontWeight.w600)),
//       const SizedBox(height: 12),

//       _emiTabs(),
//       const SizedBox(height: 12),

//       Row(
//         children: [
//           Expanded(child: _scrollOnFocus(child: _miniInput("Tenure (Months)", c.months))),
//           const SizedBox(width: 8),
//           Expanded(child: _scrollOnFocus(child: _miniInput("Interest Rate (%)", c.interest))),
//         ],
//       ),

//       const SizedBox(height: 12),
//       _input("Monthly EMI Amount", c.monthlyEmi),
//     ]),
//   );

//   Widget _emiTabs() => Obx(() => Row(
//     children: EmiCycle.values.map((e) {
//       final active = c.emiCycle.value == e;
//       final label = e == EmiCycle.monthly
//           ? "Monthly"
//           : e == EmiCycle.weekly
//           ? "Weekly"
//           : "Daily";

//       return Expanded(
//         child: GestureDetector(
//           onTap: () => c.emiCycle.value = e,
//           child: Container(
//             padding: const EdgeInsets.symmetric(vertical: 10),
//             margin: const EdgeInsets.only(right: 8),
//             decoration: BoxDecoration(
//               color: active ? const Color(0xff4F6BED) : Colors.transparent,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: const Color(0xffCBD3EE)),
//             ),
//             child: Center(
//               child: Text(label, style: TextStyle(color: active ? Colors.white : Colors.black)),
//             ),
//           ),
//         ),
//       );
//     }).toList(),
//   ));

//   Widget _loanDate(BuildContext context) => _card(
//     Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//       const Text("Loan Start Date", style: TextStyle(fontWeight: FontWeight.w600)),
//       const SizedBox(height: 12),
//       Obx(() => TextField(
//         readOnly: true,
//         onTap: () => c.pickDate(context),
//         decoration: InputDecoration(
//           hintText: c.loanStartDate.value.isEmpty ? "DD/MM/YYYY" : c.loanStartDate.value,
//           suffixIcon: const Icon(Icons.calendar_today),
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
//         ),
//       ))
//     ]),
//   );

//   Widget _miniInput(String hint, TextEditingController ctrl) {
//     return TextField(
//       controller: ctrl,
//       keyboardType: TextInputType.number,
//       decoration: InputDecoration(
//         hintText: hint,
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
//       ),
//     );
//   }

//   Widget _inputName(String hint, TextEditingController ctrl) => Padding(
//     padding: const EdgeInsets.only(bottom: 12),
//     child: TextField(
//       controller: ctrl,
//       keyboardType: TextInputType.name,
//       decoration: InputDecoration(
//         hintText: hint,
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
//       ),
//     ),
//   );

//   Widget _input(String hint, TextEditingController ctrl) => Padding(
//     padding: const EdgeInsets.only(bottom: 12),
//     child: TextField(
//       controller: ctrl,
//       keyboardType: TextInputType.number,
//       decoration: InputDecoration(
//         hintText: hint,
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
//       ),
//     ),
//   );

//   Widget _loanProviderDropdown() => Padding(
//     padding: const EdgeInsets.only(bottom: 12),
//     child: Obx(() {
//       return DropdownButtonFormField<String>(
//         value: c.selectedLoanProvider.value,
//         items: c.loanProviders
//             .map((e) => DropdownMenuItem<String>(
//           value: e,
//           child: Text(e, overflow: TextOverflow.ellipsis),
//         ))
//             .toList(),
//         onChanged: c.setLoanProvider,
//         isExpanded: true,
//         decoration: InputDecoration(
//           hintText: "Loan Provider",
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
//         ),
//       );
//     }),
//   );

//   Widget _card(Widget child) => Container(
//     padding: const EdgeInsets.all(16),
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(20),
//       boxShadow: const [BoxShadow(color: Color(0x11000000), blurRadius: 10, offset: Offset(0, 4))],
//     ),
//     child: child,
//   );

//   Widget _circleBtn(IconData i, VoidCallback onTap) => GestureDetector(
//     onTap: onTap,
//     child: Container(
//       padding: const EdgeInsets.all(10),
//       decoration: const BoxDecoration(color: Color(0xffF2F4FA), shape: BoxShape.circle),
//       child: Icon(i, size: 18),
//     ),
//   );
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:signature/signature.dart';
// import 'package:ZTSecurity/app/utils/common_bottom_button.dart';
// import 'package:ZTSecurity/modules/retailer/Add_new_key/new_key_controller.dart';
// import 'edit_key_controller.dart';

// class EditKeyScreen extends StatelessWidget {
//   final String title;
//   final NewKeyEntry entry;
//   final String keyId;
//   final String deviceId;

//   EditKeyScreen({
//     super.key,
//     required this.title,
//     required this.entry,
//     required this.keyId,
//     required this.deviceId,
//   });

//   String get _tag => "edit_${entry.name}_$keyId";

//   EditKeyController get c =>
//       Get.find<EditKeyController>(tag: _tag);

//   static const Color kPrimary = Color(0xFFFF6B00);
//   static const Color kBg = Color(0xFFFFF7F0);

//   @override
//   Widget build(BuildContext context) {
//     if (!Get.isRegistered<EditKeyController>(
//       tag: _tag,
//     )) {
//       Get.put(
//         EditKeyController(
//           entry: entry,
//           keyId: keyId,
//           deviceId: deviceId,
//         ),
//         tag: _tag,
//       );
//     }

//     return Scaffold(
//       backgroundColor: kBg,

//       floatingActionButtonLocation:
//           FloatingActionButtonLocation.centerDocked,

//       floatingActionButton: Obx(
//         () => Padding(
//           padding:
//               const EdgeInsets.symmetric(
//             horizontal: 16,
//           ),
//           child:
//               CommonBottomButtonUpdate(
//             title: c.isUpdating.value
//                 ? "Updating..."
//                 : "Update Customer",
//             showAgreement: false,
//             onTap:
//                 c.updateCustomer,
//           ),
//         ),
//       ),

//       body: Obx(() {
//         if (c.isLoading.value) {
//           return const Center(
//             child:
//                 CircularProgressIndicator(),
//           );
//         }

//         return SafeArea(
//           child:
//               SingleChildScrollView(
//             padding:
//                 const EdgeInsets.fromLTRB(
//               16,
//               16,
//               16,
//               130,
//             ),
//             child: Column(
//               children: [
//                 _header(),
//                 const SizedBox(
//                     height: 16),
//                 _customerCard(
//                     context),
//                 const SizedBox(
//                     height: 16),
//                 _signatureCard(),
//                 const SizedBox(
//                     height: 16),
//                 _emiExpandable(),
//               ],
//             ),
//           ),
//         );
//       }),
//     );
//   }

//   Widget _header() {
//     return Row(
//       children: [
//         InkWell(
//           onTap: () =>
//               Get.back(),
//           child: Container(
//             padding:
//                 const EdgeInsets.all(
//                     12),
//             decoration:
//                 const BoxDecoration(
//               color:
//                   Colors.white,
//               shape:
//                   BoxShape.circle,
//             ),
//             child: const Icon(
//               Icons
//                   .arrow_back_ios_new,
//               color:
//                   kPrimary,
//               size: 18,
//             ),
//           ),
//         ),

//         const SizedBox(
//             width: 12),

//         Expanded(
//           child: Text(
//             title,
//             style:
//                 const TextStyle(
//               fontSize: 20,
//               fontWeight:
//                   FontWeight.bold,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _customerCard(
//       BuildContext context) {
//     return _card(
//       child: Column(
//         children: [
//           Obx(() {
//             final String local =
//                 c.customerProductImagePath
//                     .value;

//             final String url =
//                 c.existingProductImageUrl
//                     .value;

//             // FIXED
//             ImageProvider<Object>?
//                 provider;

//             if (local
//                 .isNotEmpty) {
//               provider =
//                   FileImage(
//                 File(local),
//               );
//             } else if (url
//                 .isNotEmpty) {
//               provider =
//                   NetworkImage(
//                 url,
//               );
//             }

//             return GestureDetector(
//               onTap: () => c
//                   .showImagePickOptions(
//                       context),
//               child: Column(
//                 children: [
//                   CircleAvatar(
//                     radius: 42,
//                     backgroundColor:
//                         kPrimary
//                             .withOpacity(
//                                 .1),

//                     backgroundImage:
//                         provider,

//                     child:
//                         provider ==
//                                 null
//                             ? const Icon(
//                                 Icons
//                                     .camera_alt,
//                                 color:
//                                     kPrimary,
//                               )
//                             : null,
//                   ),

//                   const SizedBox(
//                       height:
//                           8),

//                   const Text(
//                     "Customer Photo",
//                     style:
//                         TextStyle(
//                       fontWeight:
//                           FontWeight
//                               .w600,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }),

//           const SizedBox(
//               height: 20),

//           _field(
//             "Customer Name",
//             c.customerName,
//             Icons.person,
//           ),

//           _field(
//             "Mobile Number",
//             c.mobile,
//             Icons.phone,
//           ),

//           _field(
//             "IMEI 1",
//             c.imei,
//             Icons.phone_android,
//             readOnly: true,
//           ),

//           _field(
//             "IMEI 2",
//             c.imei2,
//             Icons.phone_android,
//             readOnly: true,
//           ),

//           _loanProvider(),
//         ],
//       ),
//     );
//   }

//   Widget _signatureCard() {
//     return _card(
//       child: Column(
//         crossAxisAlignment:
//             CrossAxisAlignment
//                 .start,
//         children: [
//           const Text(
//             "Customer Signature",
//             style:
//                 TextStyle(
//               fontWeight:
//                   FontWeight.bold,
//               fontSize: 16,
//             ),
//           ),

//           const SizedBox(
//               height: 12),

//           Container(
//             height: 160,
//             decoration:
//                 BoxDecoration(
//               borderRadius:
//                   BorderRadius
//                       .circular(
//                           18),
//               border: Border.all(
//                 color: Colors
//                     .grey
//                     .shade300,
//               ),
//             ),
//             child:
//                 Signature(
//               controller: c
//                   .signatureController,
//               backgroundColor:
//                   Colors.white,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _emiExpandable() {
//     return Obx(
//       () => _card(
//         child: Column(
//           children: [
//             InkWell(
//               onTap: () => c
//                   .showMore
//                   .toggle(),
//               child: Row(
//                 children: [
//                   const Icon(
//                     Icons
//                         .currency_rupee,
//                     color:
//                         kPrimary,
//                   ),

//                   const SizedBox(
//                       width:
//                           10),

//                   const Expanded(
//                     child:
//                         Text(
//                       "EMI Details",
//                       style:
//                           TextStyle(
//                         fontWeight:
//                             FontWeight.bold,
//                       ),
//                     ),
//                   ),

//                   Icon(
//                     c.showMore
//                             .value
//                         ? Icons
//                             .keyboard_arrow_up
//                         : Icons
//                             .keyboard_arrow_down,
//                   ),
//                 ],
//               ),
//             ),

//             if (c.showMore
//                 .value) ...[
//               const SizedBox(
//                   height:
//                       16),

//               _field(
//                 "Months",
//                 c.months,
//                 Icons
//                     .calendar_month,
//               ),

//               _field(
//                 "Interest %",
//                 c.interest,
//                 Icons.percent,
//               ),

//               _field(
//                 "Monthly EMI",
//                 c.monthlyEmi,
//                 Icons
//                     .currency_rupee,
//               ),
//             ]
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _loanProvider() {
//     return Obx(
//       () =>
//           DropdownButtonFormField<
//               String>(
//         value: c
//             .selectedLoanProvider
//             .value,

//         items: c
//             .loanProviders
//             .map(
//               (e) =>
//                   DropdownMenuItem(
//                 value: e,
//                 child:
//                     Text(e),
//               ),
//             )
//             .toList(),

//         onChanged: c
//             .setLoanProvider,

//         decoration:
//             _inputDecoration(
//           "Loan Provider",
//           Icons
//               .account_balance,
//         ),
//       ),
//     );
//   }

//   Widget _field(
//     String hint,
//     TextEditingController
//         controller,
//     IconData icon, {
//     bool readOnly = false,
//   }) {
//     return Padding(
//       padding:
//           const EdgeInsets.only(
//               bottom: 14),
//       child: TextField(
//         controller:
//             controller,
//         readOnly:
//             readOnly,
//         decoration:
//             _inputDecoration(
//           hint,
//           icon,
//         ),
//       ),
//     );
//   }

//   InputDecoration
//       _inputDecoration(
//     String hint,
//     IconData icon,
//   ) {
//     return InputDecoration(
//       hintText: hint,

//       prefixIcon: Icon(
//         icon,
//         color: kPrimary,
//       ),

//       filled: true,
//       fillColor:
//           Colors.white,

//       border:
//           OutlineInputBorder(
//         borderRadius:
//             BorderRadius
//                 .circular(
//                     18),
//         borderSide:
//             BorderSide.none,
//       ),
//     );
//   }

//   Widget _card({
//     required Widget child,
//   }) {
//     return Container(
//       width:
//           double.infinity,

//       padding:
//           const EdgeInsets.all(
//               18),

//       decoration:
//           BoxDecoration(
//         color:
//             Colors.white,

//         borderRadius:
//             BorderRadius
//                 .circular(
//                     24),

//         boxShadow: [
//           BoxShadow(
//             color: Colors
//                 .black
//                 .withOpacity(
//                     .05),
//             blurRadius:
//                 10,
//           ),
//         ],
//       ),

//       child: child,
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:signature/signature.dart';
import 'package:ZTSecurity/modules/retailer/Add_new_key/new_key_controller.dart';
import 'package:ZTSecurity/modules/retailer/dashboard/dashboard_retailer.dart';
import 'edit_key_controller.dart';

// ── Theme (same as NewKeyScreen) ──────────────────────────────
const _kBg      = Color(0xFFFFFDE7);
const _kPrimary = Color(0xFF7B1F4B);
const _kBorder  = Color(0xFFFFB74D);
const _kHint    = Color(0xFFAAAAAA);
const _kWhite   = Colors.white;
// ─────────────────────────────────────────────────────────────

class EditKeyScreen extends StatelessWidget {
  final String title;
  final NewKeyEntry entry;
  final String keyId;
  final String deviceId;

  EditKeyScreen({
    super.key,
    required this.title,
    required this.entry,
    required this.keyId,
    required this.deviceId,
  });

  String get _tag => "edit_${entry.name}_$keyId";
  EditKeyController get c => Get.find<EditKeyController>(tag: _tag);

  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<EditKeyController>(tag: _tag)) {
      Get.put(
        EditKeyController(entry: entry, keyId: keyId, deviceId: deviceId),
        tag: _tag,
      );
    }

    return PopScope(
      canPop: false,
      onPopInvoked: (_) async {
        final ok = await c.confirmExitAndClear();
        if (ok) {
          Get.delete<EditKeyController>(tag: _tag, force: true);
          Get.back();
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: _kBg,
        body: Obx(() {
          if (c.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(color: _kPrimary),
            );
          }

          return SingleChildScrollView(
            controller: _scrollController,
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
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

                // ── Customer + Product Image ──
                _imagePicker(context),
                const SizedBox(height: 20),

                // ── Customer Name ──
                _field(
                  hint: "Customer Name",
                  controller: c.customerName,
                  keyboardType: TextInputType.name,
                  suffix: Icons.person_outline,
                ),

                // ── Mobile Number ──
                _field(
                  hint: "Phone Number",
                  controller: c.mobile,
                  keyboardType: TextInputType.phone,
                  suffix: Icons.phone_outlined,
                  digitsOnly: true,
                  maxLength: 10,
                ),

                // ── IMEI 1 (read only) ──
                _imeiReadOnly(hint: "IMEI Number 1", controller: c.imei),

                // ── IMEI 2 (read only) ──
                _imeiReadOnly(hint: "IMEI Number 2", controller: c.imei2),

                // ── Finance Name Dropdown ──
                _loanProviderDropdown(),

                // ── Total Amount + Down Payment ──
                Row(children: [
                  Expanded(child: _amountField("Total Amount", c.productPrice)),
                  const SizedBox(width: 12),
                  Expanded(child: _amountField("Down Payment", c.downPayment)),
                ]),
                const SizedBox(height: 6),

                // ── EMI Cycle + EMI Amount ──
                Row(children: [
                  Expanded(child: _emiCycleDropdown()),
                  const SizedBox(width: 12),
                  Expanded(child: _amountField("EMI Amount", c.monthlyEmi)),
                ]),
                const SizedBox(height: 6),

                // ── EMI Date + Balance Payment ──
                Row(children: [
                  Expanded(child: _emiDateField(context)),
                  const SizedBox(width: 12),
                  Expanded(child: _amountField("Balance Payment", c.balancePayment)),
                ]),
                const SizedBox(height: 6),

                // ── Loan No ──
                _field(
                  hint: "Loan No",
                  controller: c.months,
                  keyboardType: TextInputType.text,
                  suffix: Icons.file_copy_outlined,
                ),

                // ── Existing signature indicator ──
                Obx(() {
                  final sig = c.existingSignatureUrl.value;
                  if (sig.isEmpty) return const SizedBox.shrink();
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: const Row(children: [
                      Icon(Icons.verified, size: 16, color: Colors.green),
                      SizedBox(width: 6),
                      Text("Existing signature available",
                          style: TextStyle(fontSize: 12, color: Colors.green)),
                    ]),
                  );
                }),

                // ── Signature Block ──
                _signatureBlock(),
                const SizedBox(height: 20),

                // ── Update Button ──
                Obx(() {
                  final loading = c.isUpdating.value;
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
                      onPressed: loading ? null : () => c.updateCustomer(),
                      child: loading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2),
                            )
                          : const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.save_outlined,
                                    color: Colors.white, size: 18),
                                SizedBox(width: 8),
                                Text("Update",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700)),
                              ],
                            ),
                    ),
                  );
                }),
                const SizedBox(height: 20),
              ],
            ),
          );
        }),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  HEADER
  // ─────────────────────────────────────────
  Widget _header(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () async {
            final ok = await c.confirmExitAndClear();
            if (ok && context.mounted) {
              Get.delete<EditKeyController>(tag: _tag, force: true);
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
  }

  // ─────────────────────────────────────────
  //  IMAGE PICKER
  // ─────────────────────────────────────────
  Widget _imagePicker(BuildContext context) {
    return Obx(() {
      final localPath = c.customerProductImagePath.value;
      final hasLocal = localPath.isNotEmpty;
      final url = c.existingProductImageUrl.value;

      Widget avatar;
      if (hasLocal) {
        avatar = ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.file(File(localPath), width: 48, height: 48, fit: BoxFit.cover),
        );
      } else if (url.isNotEmpty) {
        avatar = ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(url, width: 48, height: 48, fit: BoxFit.cover),
        );
      } else {
        avatar = const CircleAvatar(
          backgroundColor: Color(0xFFFF6F00),
          child: Icon(Icons.camera_alt_outlined, color: Colors.white),
        );
      }

      return InkWell(
        onTap: () => c.showImagePickOptions(context),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: avatar,
          title: const Text(
            "Customer + Product Image",
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            hasLocal
                ? "New image selected"
                : (url.isNotEmpty ? "Existing image" : "Upload photos"),
            style: const TextStyle(color: Color(0xff4F6BED)),
          ),
          trailing: const Icon(Icons.chevron_right),
        ),
      );
    });
  }

  // ─────────────────────────────────────────
  //  STYLED FIELD
  // ─────────────────────────────────────────
  Widget _field({
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    IconData? suffix,
    int? maxLength,
    bool digitsOnly = false,
  }) {
    return _scrollOnFocus(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: TextField(
          controller: controller,
          keyboardType: keyboardType,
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
  //  IMEI READ-ONLY
  // ─────────────────────────────────────────
  Widget _imeiReadOnly({
    required String hint,
    required TextEditingController controller,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: TextField(
        controller: controller,
        readOnly: true,
        style: const TextStyle(fontSize: 14, color: Colors.black54),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: _kHint),
          filled: true,
          fillColor: const Color(0xFFF5F5F5),
          suffixIcon: const Icon(Icons.lock_outline, size: 16, color: _kHint),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 1.2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 1.2),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  AMOUNT FIELD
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
          suffixIcon: const Icon(Icons.currency_rupee, size: 18, color: _kPrimary),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: _kBorder, width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: _kPrimary, width: 1.8),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  LOAN PROVIDER DROPDOWN
  // ─────────────────────────────────────────
  // Widget _loanProviderDropdown() {
  //   return Padding(
  //     padding: const EdgeInsets.only(bottom: 6),
  //     child: Obx(() {
  //       return DropdownButtonFormField<String>(
  //         value: c.selectedLoanProvider.value,
  //         items: c.loanProviders
  //             .map((e) => DropdownMenuItem<String>(
  //                   value: e,
  //                   child: Text(e, overflow: TextOverflow.ellipsis),
  //                 ))
  //             .toList(),
  //         onChanged: c.setLoanProvider,
  //         isExpanded: true,
  //         style: const TextStyle(fontSize: 14, color: Colors.black87),
  //         decoration: _deco("Enter Finance Name"),
  //       );
  //     }),
  //   );
  // }
  Widget _loanProviderDropdown() {
  return Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Obx(() {
      final items = c.loanProviders
          .where((e) => e.trim().isNotEmpty && e.trim() != "-")
          .toSet()
          .toList();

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
}
String? _safeDropdownValue(String? value, List<String> items) {
  if (value == null) return null;

  final v = value.trim();

  if (v.isEmpty || v == "-") {
    return null;
  }

  return items.contains(v) ? v : null;
}

  // ─────────────────────────────────────────
  //  EMI CYCLE DROPDOWN
  // ─────────────────────────────────────────
  Widget _emiCycleDropdown() {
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
          decoration: _deco("EMI Cycle"),
        ));
  }

  // ─────────────────────────────────────────
  //  EMI DATE FIELD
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
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          ),
        ));
  }

  // ─────────────────────────────────────────
  //  SIGNATURE BLOCK
  // ─────────────────────────────────────────
  Widget _signatureBlock() {
    return Obx(() {
      final isEditing = c.isSignatureEditing.value;
      final existingUrl = c.existingSignatureUrl.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Canvas ──
          Container(
            width: double.infinity,
            height: 130,
            decoration: BoxDecoration(
              color: _kWhite,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isEditing ? _kPrimary : _kBorder,
                width: isEditing ? 1.8 : 1.5,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: isEditing
                  ? Signature(
                      controller: c.signatureController,
                      backgroundColor: Colors.transparent,
                    )
                  : existingUrl.isNotEmpty
                      ? Image.network(existingUrl, fit: BoxFit.contain)
                      : const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.draw_outlined,
                                  size: 30, color: Color(0xFFFFB74D)),
                              SizedBox(height: 6),
                              Text("Customer Signature",
                                  style: TextStyle(
                                      color: _kPrimary,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600)),
                              SizedBox(height: 2),
                              Text("Tap 'Edit' to add signature",
                                  style: TextStyle(
                                      color: _kHint, fontSize: 11)),
                            ],
                          ),
                        ),
            ),
          ),

          const SizedBox(height: 8),

          // ── Edit / Reset buttons ──
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (!isEditing)
                GestureDetector(
                  onTap: () => c.startEditingSignature(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F2FD),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text("Edit Signature",
                        style: TextStyle(
                            color: Color(0xFF1565C0),
                            fontWeight: FontWeight.w700,
                            fontSize: 12)),
                  ),
                ),
              if (isEditing)
                GestureDetector(
                  onTap: () => c.resetSignature(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEBEE),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text("Reset",
                        style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.w700,
                            fontSize: 12)),
                  ),
                ),
            ],
          ),
        ],
      );
    });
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
      suffixIcon: suffix != null
          ? Icon(suffix, color: _kPrimary, size: 22)
          : null,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: _kBorder, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: _kPrimary, width: 1.8),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
}