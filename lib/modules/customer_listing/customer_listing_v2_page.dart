// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:ZTSecurity/app/utils/date_formate.dart';
// // import 'package:ZTSecurity/model/user_model.dart';
// // import 'package:ZTSecurity/modules/customer_listing/customer_details/customer_detail_v2_controller.dart';
// // import 'package:ZTSecurity/modules/customer_listing/customer_details/customer_detail_v2_page.dart';
// // import 'package:ZTSecurity/modules/retailer/Add_new_key/new_key_controller.dart';
// // import 'package:ZTSecurity/modules/retailer/dashboard/dashboard_retailer.dart';
// // import 'package:ZTSecurity/modules/retailer/edit_key/edit_key.dart';

// // import 'customer_listing_v2_controller.dart';

// // class CustomerListingV2Page extends StatelessWidget {
// //   final String? title;
// //   CustomerListingV2Page({super.key, this.title});

// //   final _scrollCtrl = ScrollController();

// //   @override
// //   Widget build(BuildContext context) {
// //     if (Get.isRegistered<CustomerListingV2Controller>()) {
// //       Get.delete<CustomerListingV2Controller>(force: true);
// //     }
// //     final CustomerListingV2Controller c = Get.put(CustomerListingV2Controller());

// //     _scrollCtrl.addListener(() {
// //       if (_scrollCtrl.position.pixels >= _scrollCtrl.position.maxScrollExtent - 200) {
// //         c.loadMore();
// //       }
// //     });

// //     final appBarTitle =
// //     (title != null && title!.trim().isNotEmpty) ? title!.trim() : "Users";

// //     return Scaffold(
// //       backgroundColor: const Color(0xffF6F8FC),
// //       appBar: AppBar(
// //         backgroundColor: Colors.transparent,
// //         elevation: 0,
// //         leading: const BackButton(color: Colors.black),
// //         title: Text(appBarTitle, style: const TextStyle(color: Colors.black)),
// //         centerTitle: true,
// //       ),
// //       body: Column(
// //         children: [
// //           _searchBar(c),
// //           Expanded(
// //             child: Obx(() {
// //               if (c.isLoading.value) {
// //                 return const Center(child: CircularProgressIndicator());
// //               }

// //               if (c.filteredUsers.isEmpty) {
// //                 return const Center(child: Text("No users found"));
// //               }

// //               return RefreshIndicator(
// //                 onRefresh: () => c.refreshList(),
// //                 child: ListView.builder(
// //                   controller: _scrollCtrl,
// //                   physics: const AlwaysScrollableScrollPhysics(), // 🔥 MUST

// //                   padding: const EdgeInsets.all(16),
// //                   itemCount: c.filteredUsers.length + 1,
// //                   itemBuilder: (_, i) {
// //                     if (i == c.filteredUsers.length) {
// //                       return Obx(() {
// //                         if (c.isLoadingMore.value) {
// //                           return const Padding(
// //                             padding: EdgeInsets.symmetric(vertical: 16),
// //                             child: Center(child: CircularProgressIndicator()),
// //                           );
// //                         }
// //                         return const SizedBox(height: 20);
// //                       });
// //                     }

// //                     return _userCard(c.filteredUsers[i], context);
// //                   },
// //                 ),
// //               );
// //             }),
// //           )
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _searchBar(CustomerListingV2Controller c) {
// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: TextField(
// //         onChanged: (v) => c.search.value = v,
// //         decoration: InputDecoration(
// //           hintText: 'Search name, mobile, IMEI',
// //           prefixIcon: const Icon(Icons.search),
// //           filled: true,
// //           fillColor: Colors.white,
// //           border: OutlineInputBorder(
// //             borderRadius: BorderRadius.circular(30),
// //             borderSide: BorderSide.none,
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _userCard(UserModel u, BuildContext context) {
// //     return Container(
// //       margin: const EdgeInsets.only(bottom: 16),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(16),
// //         boxShadow: const [
// //           BoxShadow(color: Colors.black12, blurRadius: 6),
// //         ],
// //       ),
// //       child: Column(
// //         children: [
// //           _cardHeader(u),
// //           const Divider(height: 1),
// //           Padding(
// //             padding: const EdgeInsets.all(12),
// //             child: Row(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 _avatar(u),
// //                 const SizedBox(width: 12),
// //                 Expanded(child: _details(u)),
// //                 const VerticalDashedDivider(height: 135),
// //                 _tags(u),
// //               ],
// //             ),
// //           ),
// //           const Divider(height: 1),
// //           _actions(u, context),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _cardHeader(UserModel u) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //         children: [
// //           Text('Key ID: ${u.keyId}', style: const TextStyle(fontWeight: FontWeight.w600)),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _avatar(UserModel u) {
// //     final String? imageUrl = u.productImage.isNotEmpty ? u.productImage.first : null;

// //     return ClipRRect(
// //       borderRadius: BorderRadius.circular(12),
// //       child: Container(
// //         width: 60,
// //         height: 66,
// //         color: const Color(0xffEEF1FF),
// //         child: imageUrl == null
// //             ? const Icon(Icons.image_not_supported, size: 26, color: Colors.grey)
// //             : Image.network(
// //           imageUrl,
// //           fit: BoxFit.cover,
// //           errorBuilder: (_, __, ___) =>
// //           const Icon(Icons.broken_image, size: 26, color: Colors.grey),
// //           loadingBuilder: (context, child, progress) {
// //             if (progress == null) return child;
// //             return const Center(
// //               child: SizedBox(
// //                 width: 16,
// //                 height: 16,
// //                 child: CircularProgressIndicator(strokeWidth: 2),
// //               ),
// //             );
// //           },
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _details(UserModel u) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Text('Name: ${u.name}'),
// //         Text('Mobile: ${u.mobile}'),
// //         Text('IMEI: ${u.imei}'),
// //         Text('Loan by: ${u.loanBy}', style: const TextStyle(fontWeight: FontWeight.w600)),
// //         const SizedBox(height: 6),
// //         Container(
// //           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
// //           decoration: BoxDecoration(
// //             color: const Color(0xffEEF2FF),
// //             borderRadius: BorderRadius.circular(20),
// //           ),
// //           child: Text('EMI Status: ${u.emi}', style: const TextStyle(color: Colors.blue)),
// //         )
// //       ],
// //     );
// //   }

// //   Widget _tags(UserModel u) {
// //     final date = formatApiDate(u.createdDate);
// //     final time = formatApiTime(u.createdDate);

// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.end,
// //       children: [
// //         _chip(u.deviceType, Colors.blue),
// //         _chip(u.loanBy, Colors.orange),
// //         _chip(date, Colors.green),
// //         _chip(time, Colors.purple),
// //       ],
// //     );
// //   }

// //   Widget _chip(String text, Color color) {
// //     return Container(
// //       constraints: const BoxConstraints(maxWidth: 120),
// //       margin: const EdgeInsets.only(bottom: 6),
// //       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
// //       decoration: BoxDecoration(
// //         color: color.withOpacity(0.12),
// //         borderRadius: BorderRadius.circular(20),
// //         border: Border.all(
// //           color: color.withOpacity(0.4),
// //           width: 0.8,
// //         ),
// //       ),
// //       child: Text(
// //         text,
// //         maxLines: 1,
// //         overflow: TextOverflow.ellipsis,
// //         style: TextStyle(
// //           color: color,
// //           fontSize: 12,
// //           fontWeight: FontWeight.w600,
// //           height: 1.2,
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _actions(UserModel u, context) {
// //     return Padding(
// //       padding: const EdgeInsets.all(12),
// //       child: Row(
// //         children: [
// //           Expanded(
// //             child: ElevatedButton(
// //               onPressed: () {
               
// //                   Get.to(
// //                         () => CustomerDetailV2Page(),
// //                     arguments: {
// //                       "customerId": u.deviceId, // yaha hum _id pass kar rahe
// //                       "deviceId": u.deviceId,
// //                     },
// //                     binding: BindingsBuilder(() {
// //                       Get.put(CustomerDetailV2Controller());
// //                       Get.put(NewKeyController(entry: NewKeyEntry.android));
// //                     }),
// //                   );
// //               },
// //               style: ElevatedButton.styleFrom(
// //                 backgroundColor: const Color(0xff4F6BED),
// //                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
// //               ),
// //               child: const Text('View Details', style: TextStyle(color: Colors.white)),
// //             ),
// //           ),
// //           const SizedBox(width: 8),
// //           Builder(
// //             builder: (ctx) {
// //               final key = GlobalKey();

// //               return InkResponse(
// //                 key: key,
// //                 radius: 22,
// //                 onTap: () => _showMoreMenuFromKeyV2(ctx, key, u),
// //                 child: const Padding(
// //                   padding: EdgeInsets.all(6),
// //                   child: Icon(Icons.more_vert, size: 22),
// //                 ),
// //               );
// //             },
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class VerticalDashedDivider extends StatelessWidget {
// //   final double height;
// //   final Color color;

// //   const VerticalDashedDivider({
// //     super.key,
// //     this.height = 80,
// //     this.color = const Color(0xFFD6DEEB),
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return SizedBox(
// //       height: height,
// //       child: Column(
// //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //         children: List.generate(
// //           12,
// //               (index) => Container(
// //             width: 1.2,
// //             height: 6,
// //             color: color,
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // void _showMoreMenuFromKeyV2(BuildContext context, GlobalKey key, UserModel u) async {
// //   final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
// //   final RenderBox button = key.currentContext!.findRenderObject() as RenderBox;

// //   final Offset topLeft = button.localToGlobal(Offset.zero, ancestor: overlay);
// //   final Offset bottomRight =
// //   button.localToGlobal(button.size.bottomRight(Offset.zero), ancestor: overlay);

// //   final RelativeRect position = RelativeRect.fromRect(
// //     Rect.fromPoints(topLeft, bottomRight),
// //     Offset.zero & overlay.size,
// //   );

// //   if (Get.isRegistered<CustomerListingV2Controller>()) {
// //     Get.delete<CustomerListingV2Controller>(force: true);
// //   }
// //   final CustomerListingV2Controller c = Get.put(CustomerListingV2Controller());

// //   final value = await showMenu<String>(
// //     context: context,
// //     color: Colors.white,
// //     elevation: 10,
// //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// //     position: position,
// //     items: [
// //       PopupMenuItem(
// //         value: 'qr',
// //         child: Row(
// //           children: const [
// //             Icon(Icons.qr_code_2, size: 20, color: Colors.black),
// //             SizedBox(width: 10),
// //             Text('Show QR', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
// //           ],
// //         ),
// //       ),
// //       PopupMenuItem(
// //         value: 'edit',
// //         child: Row(
// //           children: const [
// //             Icon(Icons.edit, size: 20, color: Colors.black),
// //             SizedBox(width: 10),
// //             Text('Edit', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
// //           ],
// //         ),
// //       ),
// //     ],
// //   );

// //   if (value == 'qr') {
// //     // c.fetchRetailerDashboardQR();
// //     c.openUserQr(u);

// //     // yaha later customer-specific QR flow add kar sakte ho
// //   } else if (value == 'edit') {
// //     final entry = _entryFromUserV2(u);
    
// //     Get.to(
// //           () => EditKeyScreen(
// //         title: "Edit Customer",
// //         entry: NewKeyEntry.android,
// //         keyId: u.keyId,
// //         deviceId: u.deviceId,
// //       ),
// //       arguments: {
// //         "user": u, // FULL OBJECT PASS
// //       },
// //     );
// //   }
// // }


// // NewKeyEntry _entryFromUserV2(dynamic u) {
// //   final t = (u.deviceType ?? u.keyType ?? "").toString().toUpperCase();

// //   if (t.contains("IPHONE") || t.contains("IOS")) return NewKeyEntry.iphone;
// //   if (t.contains("RUNNING")) return NewKeyEntry.running;
// //   return NewKeyEntry.android;
// // }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ZTSecurity/app/utils/date_formate.dart';
import 'package:ZTSecurity/model/user_model.dart';
import 'package:ZTSecurity/modules/customer_listing/customer_details/customer_detail_v2_controller.dart';
import 'package:ZTSecurity/modules/customer_listing/customer_details/customer_detail_v2_page.dart';
import 'package:ZTSecurity/modules/retailer/Add_new_key/new_key_controller.dart';
import 'package:ZTSecurity/modules/retailer/dashboard/dashboard_retailer.dart';
import 'package:ZTSecurity/modules/retailer/edit_key/edit_key.dart';

import 'customer_listing_v2_controller.dart';

class CustomerListingV2Page extends StatelessWidget {
  final String? title;
  CustomerListingV2Page({super.key, this.title});

  final _scrollCtrl = ScrollController();

  @override
  Widget build(BuildContext context) {
    if (Get.isRegistered<CustomerListingV2Controller>()) {
      Get.delete<CustomerListingV2Controller>(force: true);
    }
    final CustomerListingV2Controller c = Get.put(CustomerListingV2Controller());

    _scrollCtrl.addListener(() {
      if (_scrollCtrl.position.pixels >= _scrollCtrl.position.maxScrollExtent - 200) {
        c.loadMore();
      }
    });

    final appBarTitle =
        (title != null && title!.trim().isNotEmpty) ? title!.trim() : "Users";

    return Scaffold(
      // backgroundColor: const Color.fromARGB(255, 252, 249, 246),
   backgroundColor:Color(0xFFFFF5EE),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: Text(appBarTitle, style: const TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _searchBar(c),
          Expanded(
            child: Obx(() {
              if (c.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (c.filteredUsers.isEmpty) {
                return const Center(child: Text("No users found"));
              }

              return RefreshIndicator(
                onRefresh: () => c.refreshList(),
                child: ListView.builder(
                  controller: _scrollCtrl,
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  itemCount: c.filteredUsers.length + 1,
                  itemBuilder: (_, i) {
                    if (i == c.filteredUsers.length) {
                      return Obx(() {
                        if (c.isLoadingMore.value) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }
                        return const SizedBox(height: 20);
                      });
                    }
                    return _userCard(c.filteredUsers[i], context, c);
                  },
                ),
              );
            }),
          )
        ],
      ),
    );
  }

  Widget _searchBar(CustomerListingV2Controller c) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        onChanged: (v) => c.search.value = v,
        decoration: InputDecoration(
          hintText: 'Search name, mobile, IMEI',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  MAIN CARD — Photo jaisa exact layout
  //  Card click = View Details
  //  Right side = QR icon + Edit icon
  // ─────────────────────────────────────────

  Widget _userCard(UserModel u, BuildContext context, CustomerListingV2Controller c) {
    return GestureDetector(
      onTap: () {
        // Poora card click pe View Details
        Get.to(
          () => CustomerDetailV2Page(),
          arguments: {
            "customerId": u.deviceId,
            "deviceId": u.deviceId,
          },
          binding: BindingsBuilder(() {
            Get.put(CustomerDetailV2Controller());
            Get.put(NewKeyController(entry: NewKeyEntry.android));
          }),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 6),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left: Product Image
              _avatar(u),
              const SizedBox(width: 14),

              // Center: All text info
              Expanded(child: _details(u)),

              // Right: QR + Edit icons (photo jaisa)
              _rightActions(u, context, c),
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatar(UserModel u) {
    final String? imageUrl =
        u.productImage.isNotEmpty ? u.productImage.first : null;

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 72,
        height: 82,
        color: const Color(0xffEEF1FF),
        child: imageUrl == null
            ? const Icon(Icons.image_not_supported, size: 28, color: Colors.grey)
            : Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.broken_image, size: 28, color: Colors.grey),
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Center(
                    child: SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  );
                },
              ),
      ),
    );
  }

  Widget _details(UserModel u) {
    final date = formatApiDate(u.createdDate);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Key ID — bold
        Text(
          'Key ID : ${u.keyId}',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Color(0xFF1A1A2E),
          ),
        ),
        const SizedBox(height: 3),
        Text(
          'Name : ${u.name}',
          style: const TextStyle(fontSize: 13, color: Color(0xFF333333)),
        ),
        const SizedBox(height: 2),
        Text(
          'Mobile : ${u.mobile}',
          style: const TextStyle(fontSize: 13, color: Color(0xFF333333)),
        ),
        const SizedBox(height: 2),
        Text(
          'IMEI :${u.imei}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 12, color: Color(0xFF555555)),
        ),
        const SizedBox(height: 2),
        Text(
          'Loan by : ${u.loanBy}',
          style: const TextStyle(fontSize: 13, color: Color(0xFF333333)),
        ),
        const SizedBox(height: 2),
        Text(
          'Created on : $date',
          style: const TextStyle(fontSize: 12, color: Color(0xFF666666)),
        ),
        const SizedBox(height: 6),
        // Status line — bold label + colored value
        _statusRow(_statusLabel(u.status)),
        
      ],
    );
  }

  /// Returns a clean display label for each status
  String _statusLabel(UserStatus s) {
    switch (s) {
      case UserStatus.active:
        return 'Active';
      case UserStatus.pending:
        return 'Pending';
      case UserStatus.locked:
        return 'Lock';
      case UserStatus.removed:
        return 'Remove';
    }
  }

  Widget _statusRow(String status) {
    final Color statusColor;
    final lc = status.toLowerCase();
    if (lc == 'active') {
      statusColor = const Color(0xFF22C55E);   // green
    } else if (lc == 'pending') {
      statusColor = const Color(0xFFF59E0B);   // amber
    } else if (lc == 'lock') {
      statusColor = const Color(0xFFE85D04);   // orange
    } else {
      statusColor = const Color(0xFFEF4444);   // red (remove)
    }

    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 13),
        children: [
          const TextSpan(
            text: 'Status: ',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
          ),
          TextSpan(
            text: status,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: statusColor,
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────
  //  RIGHT SIDE ICONS
  //  Photo mein exactly aisa dikh raha:
  //  - QR code icon (upar)
  //  - Edit icon bordered box (neeche)
  // ─────────────────────────────────────────

  Widget _rightActions(UserModel u, BuildContext context, CustomerListingV2Controller c) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // QR Icon — tap karne pe QR dikhega
        GestureDetector(
          onTap: () {
            c.openUserQr(u);
          },
          child: const Icon(
            Icons.qr_code_2,
            size: 40,
            color: Color(0xFF1A1A2E),
          ),
        ),
        const SizedBox(height: 16),
        // Edit Icon — tap karne pe edit page
        GestureDetector(
          onTap: () {
            Get.to(
              () => EditKeyScreen(
                title: "Edit Customer",
                entry: _entryFromUserV2(u),
                keyId: u.keyId,
                deviceId: u.deviceId,
              ),
              arguments: {
                "user": u,
              },
            );
          },
          behavior: HitTestBehavior.opaque,
          child: Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFBBBBBB), width: 1.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.edit_outlined,
              size: 22,
              color: Color(0xFF444444),
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────
//  Vertical Dashed Divider (unchanged)
// ─────────────────────────────────────────

class VerticalDashedDivider extends StatelessWidget {
  final double height;
  final Color color;

  const VerticalDashedDivider({
    super.key,
    this.height = 80,
    this.color = const Color(0xFFD6DEEB),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          12,
          (index) => Container(
            width: 1.2,
            height: 6,
            color: color,
          ),
        ),
      ),
    );
  }
}

NewKeyEntry _entryFromUserV2(dynamic u) {
  final t = (u.deviceType ?? u.keyType ?? "").toString().toUpperCase();

  if (t.contains("IPHONE") || t.contains("IOS")) return NewKeyEntry.iphone;
  if (t.contains("RUNNING")) return NewKeyEntry.running;
  return NewKeyEntry.android;
}
