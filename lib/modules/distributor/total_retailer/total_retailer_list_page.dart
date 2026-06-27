// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:ZTSecurity/modules/distributor/add_retailer/add_retailer_page.dart';
// import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_card.dart';
// import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_controller.dart';



// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:ZTSecurity/modules/distributor/add_retailer/add_retailer_page.dart';
// import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_card.dart';
// import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_controller.dart';

// class TotalRetailerListPage extends StatelessWidget {
//   final String title;
//   const TotalRetailerListPage({super.key, required this.title});


//   @override
//   Widget build(BuildContext context) {

//     // final type = title.toLowerCase().contains("active")
//     //     ? RetailerListType.active
//     //     : title.toLowerCase().contains("today")
//     //     ? RetailerListType.today
//     //     : RetailerListType.total;

//     final lower = title.toLowerCase();

//     // final isDistributor = lower.contains("distributor") && !lower.contains("sub");
//     // final isSubDistributor = lower.contains("sub distributor");

//     print("lower is >>>>>>>>>>${lower}");
//     final isDistributor = lower.contains("distributor") && !lower.contains("sub");
//     final isSubDistributor = lower.contains("sub distributor");
//     final isSubRetailer = lower.contains("sub-retailer"); // 👈 FIRST CHECK
//     final isRetailer = lower.contains("retailer") && !isSubRetailer;
//     // final isRetailer = lower.contains("retailer");
//     // final isSubRetailer = lower.contains("sub-retailer");
//     print("is Sub retailr >>>>>>>>>${isSubRetailer}");

//     // final status = lower.contains("active")
//     //     ? "active"
//     //     : lower.contains("deactive")
//     //     ? "inactive"
//     //     : null;
//     final status = lower.contains("deactive")
//         ? "inactive"   // 👈 API expects this
//         : lower.contains("active")
//         ? "active"
//         : null;

//     final type = lower.contains("today")
//         ? RetailerListType.today
//         : RetailerListType.total;


//     // final c = Get.put(RetailerController(listType: type), tag: title);

//     final c = Get.put(
//       RetailerController(
//         listType: type,
//         vendorType: isDistributor
//             ? "distributor"
//             : isSubDistributor
//             ? "sub_distributor"
//             : isSubRetailer
//             ? "retailer"   // ✅ FIXED
//             : isRetailer
//             ? "vendor"
//             : null,

//         status: status,
//         tag: title, // 🔥 ADD THIS

//       ),
//       tag: title,
//     );
//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F8FF),
//       body: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.only(left: 8, right: 8, top: 50),
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0xFFDCE6FF), Color(0xFFF6F8FF)],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             child: Row(
//               children: [
//                 _circleBtn(Icons.arrow_back, () {
//                   Get.delete<RetailerController>(tag: title, force: true);
//                   Get.back();
//                 }),
//                 const SizedBox(width: 10),
//                 Text(
//                   title,maxLines:  1 ,
//                   style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
//                 ),
//                 const Spacer(),
//                 ElevatedButton.icon(
//                   onPressed: () => Get.to(AddRetailerPage()),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF3D5CFF),
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//                     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                   ),
//                   icon: const Icon(Icons.add, size: 15, color: Colors.white),
//                   label: const Text("Add Retailers", style: TextStyle(color: Colors.white)),
//                 ),
//               ],
//             ),
//           ),

//           const SizedBox(height: 10),

//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Container(
//               height: 48,
//               padding: const EdgeInsets.symmetric(horizontal: 14),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(30),
//                 boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 8)],
//               ),
//               child: Row(
//                 children: [
//                   const Icon(Icons.search, color: Colors.grey),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: TextField(
//                       controller: c.searchCtrl,
//                       decoration: const InputDecoration(
//                         hintText: "Search name, ID, mobile, email",
//                         border: InputBorder.none,
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),

//           Expanded(
//             child: Obx(() {
//               if (c.isLoading.value) {
//                 return const Center(
//                   child: CircularProgressIndicator(strokeWidth: 2.5, color: Color(0xFF3D5CFF)),
//                 );
//               }

//               if (c.filteredList.isEmpty) {
//                 return const Center(
//                   child: Text("No Retailers Found", style: TextStyle(fontSize: 14, color: Colors.grey)),
//                 );
//               }

//               return ListView.builder(
//                 controller: c.scrollController, // 🔥 ADD THIS

//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 itemCount: c.filteredList.length,
//                 itemBuilder: (_, i) => RetailerCard(
//                   retailer: c.filteredList[i],
//                   controller: c, // ✅ pass controller so toggle works (tag issue solved)
//                 ),
//               );
//             }),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _circleBtn(IconData icon, VoidCallback onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 40,
//         width: 40,
//         decoration: BoxDecoration(color: Colors.white.withOpacity(0.5), shape: BoxShape.circle),
//         child: Icon(icon),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ZTSecurity/modules/distributor/add_retailer/add_retailer_page.dart';
import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_card.dart';
import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_controller.dart';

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

class TotalRetailerListPage extends StatelessWidget {
  final String title;
  const TotalRetailerListPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final lower = title.toLowerCase();

    print("lower is >>>>>>>>>>${lower}");
    final isDistributor    = lower.contains("distributor") && !lower.contains("sub");
    final isSubDistributor = lower.contains("sub distributor");
    final isSubRetailer    = lower.contains("sub-retailer");
    final isRetailer       = lower.contains("retailer") && !isSubRetailer;

    print("is Sub retailr >>>>>>>>>${isSubRetailer}");

    final status = lower.contains("deactive")
        ? "inactive"
        : lower.contains("active")
        ? "active"
        : null;

    final type = lower.contains("today")
        ? RetailerListType.today
        : RetailerListType.total;

    final c = Get.put(
      RetailerController(
        listType: type,
        vendorType: isDistributor
            ? "distributor"
            : isSubDistributor
            ? "sub_distributor"
            : isSubRetailer
            ? "retailer"
            : isRetailer
            ? "vendor"
            : null,
        status: status,
        tag: title,
      ),
      tag: title,
    );

    return Scaffold(
      backgroundColor: _kBg,                          // ✅ orange bg
      body: Column(
        children: [
          // ── AppBar ───────────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.only(left: 8, right: 8, top: 50, bottom: 12),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [_kPrimary, _kPrimaryL],      // ✅ orange gradient
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
            child: Row(
              children: [
                _circleBtn(Icons.arrow_back_ios_new, () {
                  Get.delete<RetailerController>(tag: title, force: true);
                  Get.back();
                }),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,             // ✅ white text on orange
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: () => Get.to(AddRetailerPage()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,     // ✅ white button
                    foregroundColor: _kPrimary,        // ✅ orange text/icon
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  ),
                  icon: const Icon(Icons.add, size: 15),
                  label: const Text(
                    "Add Retailers",
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // ── Search Bar ───────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: _kCard,                         // ✅ white card
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: _kBorder, width: 1), // ✅ orange border
                boxShadow: [
                  BoxShadow(
                    color: _kPrimary.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: _kPrimary), // ✅ orange icon
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: c.searchCtrl,
                      decoration: InputDecoration(
                        hintText: "Search name, ID, mobile, email",
                        hintStyle: const TextStyle(
                          color: _kTextGrey,           // ✅ grey hint
                          fontSize: 13,
                        ),
                        border: InputBorder.none,
                      ),
                      style: const TextStyle(
                        color: _kNavy,                 // ✅ navy input text
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          // ── List ─────────────────────────────────────────────────────────
          Expanded(
            child: Obx(() {
              if (c.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: _kPrimary,                  // ✅ orange loader
                  ),
                );
              }

              if (c.filteredList.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.person_search_outlined,
                          size: 48, color: _kPrimary.withOpacity(0.4)),
                      const SizedBox(height: 10),
                      const Text(
                        "No Retailers Found",
                        style: TextStyle(
                          fontSize: 14,
                          color: _kTextGrey,           // ✅ grey empty text
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                controller: c.scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                itemCount: c.filteredList.length,
                itemBuilder: (_, i) => RetailerCard(
                  retailer: c.filteredList[i],
                  controller: c,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  // ── Circle Back Button ──────────────────────────────────────────────────
  Widget _circleBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 38,
        width: 38,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.22),       // ✅ white tint on orange
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 18), // ✅ white icon
      ),
    );
  }
}
