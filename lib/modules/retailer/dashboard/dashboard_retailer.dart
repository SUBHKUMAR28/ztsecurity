// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:ZTSecurity/app/routes/app_routes.dart';
// import 'package:ZTSecurity/modules/customer_listing/customer_listing_v2_page.dart';
// import 'package:ZTSecurity/modules/notifications/notification_page.dart';
// import 'package:ZTSecurity/modules/retailer/Add_new_key/new_key_controller.dart';
// import 'package:ZTSecurity/modules/retailer/Add_new_key/new_key_screen.dart';
// import 'package:ZTSecurity/modules/retailer/dashboard/retailer_dashboard_controller.dart';
// import 'package:ZTSecurity/modules/retailer/key_balance/key_transactions_page.dart';
// import 'package:ZTSecurity/modules/retailer/total_user/key_details_page.dart';

// enum NewKeyEntry { android, running, iphone }

// // ─── GLOBAL COLORS ────────────────────────────────────────────────────────────
// const _kOrange      = Color(0xFFE85D04);
// const _kOrangeLight = Color(0xFFFF7A2F);
// const _kBg          = Color(0xFFFFF5EE);
// const _kCard        = Colors.white;
// const _kNavy        = Color(0xFF0B2A76);

// class RetailerDashboard extends StatefulWidget {
//   const RetailerDashboard({super.key});

//   @override
//   State<RetailerDashboard> createState() => _RetailerDashboardState();
// }

// class _RetailerDashboardState extends State<RetailerDashboard> {
//   @override
//   Widget build(BuildContext context) {
//     final c = Get.put(RetailerDashboardController());

//     return Scaffold(
//       backgroundColor: _kBg,
//       body: RefreshIndicator(
//         color: _kOrange,
//         onRefresh: () => c.refreshAll(),
//         child: CustomScrollView(
//           physics: const AlwaysScrollableScrollPhysics(),
//           slivers: [
//             // ── ORANGE HEADER ──────────────────────────────────────────────
//             SliverToBoxAdapter(child: _DashHeader(c: c)),

//             // ── BODY ───────────────────────────────────────────────────────
//             SliverToBoxAdapter(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 14),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [

//                     // BANNER
//                     const SizedBox(height: 14),
//                     BannerCarousel(),

//                     // ── OVERVIEW ──────────────────────────────────────────
//                     const SizedBox(height: 22),
//                     _SectionLabel("OVERVIEW"),
//                     const SizedBox(height: 10),
//                     _OverviewCard(c: c),

//                     // ── QUICK ACTIONS ─────────────────────────────────────
//                     const SizedBox(height: 22),
//                     _SectionLabel("QUICK ACTIONS"),
//                     const SizedBox(height: 10),
//                     _QuickActionsRow(c: c),

//                     // ── ANDROID KEY & RUNNING KEY ─────────────────────────
//                     const SizedBox(height: 22),
//                     _SectionLabel("ANDROID KEY & RUNNING KEY"),
//                     const SizedBox(height: 10),

//                     Obx(() => _KeyCard(
//                           iconPath: "assets/icons/android_new.svg",
//                           iconBg: const Color(0xFFE6F4EA),
//                           iconStroke: const Color(0xFF1B8A4C),
//                           label: "Android Key",
//                           total: c.androidKeyTotal.value,
//                           active: c.androidKeyActive.value,
//                           lock: c.androidKeyLock.value,
//                           remove: c.androidKeyRemove.value,
//                           pending: c.androidKeyPending.value,
//                         )),
//                     const SizedBox(height: 12),
//                     Obx(() => _KeyCard(
//                           iconPath: "assets/icons/android_new.svg",
//                           iconBg: const Color(0xFFFFF1E6),
//                           iconStroke: _kOrange,
//                           label: "Running Key",
//                           total: c.runningKeyTotal.value,
//                           active: c.runningKeyActive.value,
//                           lock: c.runningKeyLock.value,
//                           remove: c.runningKeyRemove.value,
//                           pending: c.runningKeyPending.value,
//                         )),

//                     // ── 4 STAT CARDS (1×4 horizontal row) ────────────────
//                     const SizedBox(height: 22),
//                     _DeviceKeyStatsRow(c: c),

//                     const SizedBox(height: 40),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── DEVICE & KEY STATS GRID (4 Cards) ───────────────────────────────────────
// // ─── DEVICE & KEY STATS ROW (1×4 parallel) ───────────────────────────────────
// class _DeviceKeyStatsRow extends StatelessWidget {
//   final RetailerDashboardController c;
//   const _DeviceKeyStatsRow({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     return Obx(() => Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Expanded(
//           child: _StatCard(
//             iconPath: "assets/icons/android2.svg",
//             iconBg: const Color(0xFFEAF7ED),
//             label: "Key\nBalance",
//             value: c.keyBalance.value.toString(),
//             valueColor: const Color(0xFF0E8345),
//             borderColor: const Color(0xFFB2DFCA),
//             onTap: () => Get.to(KeyTransactionsPage()),
//           ),
//         ),
//         const SizedBox(width: 7),
//         Expanded(
//           child: _StatCard(
//             iconPath: "assets/icons/android_new.svg",
//             iconBg: const Color(0xFFFFF1E6),
//             label: "Used\nKey",
//             value: c.androidKeyTotal.value.toString(),
//             valueColor: _kOrange,
//             borderColor: const Color(0xFFFFD0B0),
//             onTap: () => Get.to(
//               CustomerListingV2Page(title: "Used Keys"),
//               arguments: {"type": "active"},
//             ),
//           ),
//         ),
//         const SizedBox(width: 7),
//         Expanded(
//           child: _StatCard(
//             iconPath: "assets/icons/total_user.svg",
//             iconBg: const Color(0xFFE8F0FF),
//             label: "Total\nDevices",
//             value: c.totalUsers.value.toString(),
//             valueColor: const Color(0xFF2D5BE3),
//             borderColor: const Color(0xFFB8CCFF),
//             // onTap: () => Get.to(KeyDetailsPage()), // abhi key details page me total devices ka data nahi aa raha, isliye temporarily customer listing page pe le ja raha hu with type total
//                     onTap: () => Get.to(
//           CustomerListingV2Page(title: "Total Devices"),
//           arguments: {"type": "total"},
//         ),
//           ),
//         ),
//         const SizedBox(width: 7),
//         Expanded(
//           child: _StatCard(
//             iconPath: "assets/icons/active_user.svg",
//             iconBg: const Color(0xFFE6F4EA),
//             label: "Active\nDevices",
//             value: c.activeUsers.value.toString(),
//             valueColor: const Color(0xFF1B8A4C),
//             borderColor: const Color(0xFFB2DFCA),
//             onTap: () => Get.to(
//               CustomerListingV2Page(title: "Active Devices"),
//               arguments: {"type": "active"},
//             ),
//           ),
//         ),
//       ],
//     ));
//   }
// }

// class _StatCard extends StatelessWidget {
//   final String iconPath;
//   final Color iconBg;
//   final String label;
//   final String value;
//   final Color valueColor;
//   final Color borderColor;
//   final VoidCallback onTap;

//   const _StatCard({
//     required this.iconPath,
//     required this.iconBg,
//     required this.label,
//     required this.value,
//     required this.valueColor,
//     required this.borderColor,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: borderColor, width: 1.2),
//           boxShadow: [
//             BoxShadow(
//               color: valueColor.withOpacity(0.08),
//               blurRadius: 8,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         padding: const EdgeInsets.all(9),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   width: 28,
//                   height: 28,
//                   decoration: BoxDecoration(
//                     color: iconBg,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Center(
//                     child: SvgPicture.asset(iconPath, width: 16, height: 16),
//                   ),
//                 ),
//                 Icon(
//                   Icons.arrow_outward_rounded,
//                   size: 12,
//                   color: valueColor.withOpacity(0.6),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Text(
//               value,
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.w900,
//                 color: valueColor,
//                 height: 1,
//               ),
//             ),
//             const SizedBox(height: 3),
//             Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 9.5,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black54,
//                 height: 1.2,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── HEADER ───────────────────────────────────────────────────────────────────
// class _DashHeader extends StatelessWidget {
//   final RetailerDashboardController c;
//   const _DashHeader({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [_kOrange, _kOrangeLight],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//       ),
//       padding: EdgeInsets.only(
//         top: MediaQuery.of(context).padding.top + 12,
//         left: 14,
//         right: 14,
//         bottom: 16,
//       ),
//       child: Row(
//         children: [
//           GestureDetector(
//             onTap: () => Get.toNamed(AppRoutes.RETAIL_ACCOUNT_PAGE),
//             child: Obx(() {
//               final img = c.profileImage.value;
//               return CircleAvatar(
//                 radius: 26,
//                 backgroundColor: Colors.white.withOpacity(0.25),
//                 backgroundImage: (img.isNotEmpty && img.startsWith("http"))
//                     ? NetworkImage(img)
//                     : const AssetImage("assets/images/profile.png")
//                         as ImageProvider,
//                 child: (img.isEmpty)
//                     ? Text(
//                         c.name.value.isNotEmpty
//                             ? c.name.value[0].toUpperCase()
//                             : "U",
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 20,
//                         ),
//                       )
//                     : null,
//               );
//             }),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Obx(() => Text(
//                       "Hi, ${c.name.value}",
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 19,
//                         fontWeight: FontWeight.w800,
//                         letterSpacing: 0.2,
//                       ),
//                     )),
//                 const SizedBox(height: 3),
//                 Obx(() => Text(
//                       c.email.value,
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.88),
//                         fontSize: 12.5,
//                       ),
//                     )),
//               ],
//             ),
//           ),
//           Stack(
//             alignment: Alignment.topRight,
//             children: [
//               GestureDetector(
//                 onTap: () => Get.to(NotificationPage()),
//                 child: Container(
//                   width: 44,
//                   height: 44,
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.18),
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                         color: Colors.white.withOpacity(0.35), width: 1),
//                   ),
//                   child: const Icon(
//                     Icons.notifications_outlined,
//                     color: Colors.white,
//                     size: 22,
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 0,
//                 right: 0,
//                 child: Container(
//                   width: 18,
//                   height: 18,
//                   decoration: BoxDecoration(
//                     color: Colors.red.shade600,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: Colors.white, width: 1.5),
//                   ),
//                   child: const Center(
//                     child: Text("0",
//                         style: TextStyle(color: Colors.white, fontSize: 9)),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── SECTION LABEL ────────────────────────────────────────────────────────────
// class _SectionLabel extends StatelessWidget {
//   final String text;
//   const _SectionLabel(this.text);

//   @override
//   Widget build(BuildContext context) => Text(
//         text,
//         style: const TextStyle(
//           color: _kOrange,
//           fontSize: 12.5,
//           fontWeight: FontWeight.w800,
//           letterSpacing: 0.7,
//         ),
//       );
// }

// // ─── OVERVIEW CARD ────────────────────────────────────────────────────────────
// class _OverviewCard extends StatelessWidget {
//   final RetailerDashboardController c;
//   const _OverviewCard({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: const Color(0xFFFFE0CC), width: 1),
//         boxShadow: [
//           BoxShadow(
//               color: Colors.orange.withOpacity(0.07),
//               blurRadius: 12,
//               offset: const Offset(0, 4)),
//         ],
//       ),
//       padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
//       child: Row(
//         children: [
//           _OvItem(
//             iconPath: "assets/icons/total_user.svg",
//             iconBg: const Color(0xFFFFF0E6),
//             label: "Total User",
//             labelColor: _kOrange,
//             valueRx: c.totalUsers,
//             // onTap: () => Get.to(KeyDetailsPage()), // Old navigation
//             onTap: () => Get.to(
//               CustomerListingV2Page(title: "Total Users"),
//               arguments: {"type": "total"},
//             ),
//           ),
//           _vLine(),
//           _OvItem(
//             iconPath: "assets/icons/active_user.svg",
//             iconBg: const Color(0xFFE6F4EA),
//             label: "Active User",
//             labelColor: const Color(0xFF1B8A4C),
//             valueRx: c.activeUsers,
//             onTap: () => Get.to(
//               CustomerListingV2Page(title: "Active Users"),
//               arguments: {"type": "active"},
//             ),
//           ),
//           _vLine(),
//           _OvItem(
//             iconPath: "assets/icons/upcoming.svg",
//             iconBg: const Color(0xFFE8F0FF),
//             label: "Today Act.",
//             labelColor: const Color(0xFF2D5BE3),
//             valueRx: c.todayActivation,
//             onTap: () => Get.to(
//               CustomerListingV2Page(title: "Today Activation"),
//               arguments: {"type": "today"},
//             ),
//           ),
//           _vLine(),
//           _OvItem(
//             iconPath: "assets/icons/lock_user.svg",
//             iconBg: const Color(0xFFFFE8EA),
//             label: "Lock User",
//             labelColor: const Color(0xFFD32F2F),
//             valueRx: c.lockUser,
//             onTap: () => Get.to(
//               CustomerListingV2Page(title: "Lock User"),
//               arguments: {"type": "lock"},
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _vLine() =>
//       Container(width: 1, height: 64, color: const Color(0xFFFFE0CC));
// }

// class _OvItem extends StatelessWidget {
//   final String iconPath;
//   final Color iconBg;
//   final String label;
//   final Color labelColor;
//   final RxInt valueRx;
//   final VoidCallback onTap;

//   const _OvItem({
//     required this.iconPath,
//     required this.iconBg,
//     required this.label,
//     required this.labelColor,
//     required this.valueRx,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: GestureDetector(
//         onTap: onTap,
//         child: Obx(() => Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Container(
//                   width: 40,
//                   height: 40,
//                   decoration: BoxDecoration(
//                     color: iconBg,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Center(
//                     child: SvgPicture.asset(iconPath, width: 22, height: 22),
//                   ),
//                 ),
//                 const SizedBox(height: 7),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 6),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Flexible(
//                         child: Text(
//                           label,
//                           style: TextStyle(
//                             color: labelColor,
//                             fontSize: 10,
//                             fontWeight: FontWeight.w700,
//                           ),
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                       Text(
//                         valueRx.value.toString(),
//                         style: const TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w800,
//                           color: Colors.black87,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             )),
//       ),
//     );
//   }
// }

// // ─── QUICK ACTIONS ────────────────────────────────────────────────────────────
// class _QuickActionsRow extends StatelessWidget {
//   final RetailerDashboardController c;
//   const _QuickActionsRow({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: _QACard(
//             title: "Add New Key",
//             iconPath: "assets/icons/android_new.svg",
//             iconBg: const Color(0xFFE6F4EA),
//             onTap: () => openNewKey(NewKeyEntry.android, "Add Android Key"),
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: _QACard(
//             title: "Add Running Key",
//             iconPath: "assets/icons/android_new.svg",
//             iconBg: const Color(0xFFFFF1E6),
//             onTap: () => openNewKey(NewKeyEntry.running, "Add Running Key"),
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: _QACard(
//             title: "Add iPhone Key",
//             iconPath: "assets/icons/apple_new.svg",
//             iconBg: const Color(0xFFE8F0FF),
//             onTap: () => Get.snackbar(
//               "iPhone Key", "Coming Soon",
//               snackPosition: SnackPosition.BOTTOM,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _QACard extends StatelessWidget {
//   final String title;
//   final String iconPath;
//   final Color iconBg;
//   final VoidCallback onTap;

//   const _QACard({
//     required this.title,
//     required this.iconPath,
//     required this.iconBg,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 108,
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: const Color(0xFFFFE0CC), width: 1),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.orange.withOpacity(0.07),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               width: 48,
//               height: 48,
//               decoration: BoxDecoration(
//                 color: iconBg,
//                 borderRadius: BorderRadius.circular(14),
//               ),
//               child: Center(
//                 child: SvgPicture.asset(iconPath, width: 28, height: 28),
//               ),
//             ),
//             const SizedBox(height: 10),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 fontSize: 11.5,
//                 fontWeight: FontWeight.w700,
//                 color: _kNavy,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── KEY STAT CARD ────────────────────────────────────────────────────────────
// class _KeyCard extends StatelessWidget {
//   final String iconPath;
//   final Color iconBg;
//   final Color iconStroke;
//   final String label;
//   final int total;
//   final int active;
//   final int lock;
//   final int remove;
//   final int pending;

//   const _KeyCard({
//     required this.iconPath,
//     required this.iconBg,
//     required this.iconStroke,
//     required this.label,
//     required this.total,
//     required this.active,
//     required this.lock,
//     required this.remove,
//     required this.pending,
//   });

//   Map<String, dynamic> _listArgs(String statusType) {
//     int keyType = 0;
//     if (label == "Android Key") {
//       keyType = 1;
//     } else if (label == "Running Key") {
//       keyType = 2;
//     }
//     return {
//       "type": statusType.toLowerCase(),
//       "key_type": keyType,
//     };
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: const Color(0xFFFFE0CC), width: 1),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.orange.withOpacity(0.07),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 36,
//                 height: 36,
//                 decoration: BoxDecoration(
//                   color: iconBg,
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(
//                       color: iconStroke.withOpacity(0.35), width: 1.2),
//                 ),
//                 child: Center(
//                   child: SvgPicture.asset(iconPath, width: 20, height: 20),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Text(
//                 label,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w800,
//                   color: _kNavy,
//                 ),
//               ),
//               const Spacer(),
//               Text(
//                 total.toString(),
//                 style: const TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.w900,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Container(
//             padding: const EdgeInsets.symmetric(vertical: 10),
//             decoration: BoxDecoration(
//               color: const Color(0xFFF8F9FF),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Row(
//               children: [
//                 _sub("Active", active, const Color(0xFF1B8A4C), () {
//                   Get.to(() => CustomerListingV2Page(), arguments: _listArgs("ACTIVE"));
//                 }),
//                 _sub("Lock", lock, _kOrange, () {
//                   Get.to(() => CustomerListingV2Page(), arguments: _listArgs("LOCK"));
//                 }),
//                 _sub("Remove", remove, const Color(0xFFD32F2F), () {
//                   Get.to(() => CustomerListingV2Page(), arguments: _listArgs("REMOVE"));
//                 }),
//                 _sub("Pending", pending, const Color(0xFF2D5BE3), () {
//                   Get.to(() => CustomerListingV2Page(), arguments: _listArgs("PENDING"));
//                 }),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _sub(String lbl, int val, Color col, VoidCallback onTap) {
//     return Expanded(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(8),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 4),
//           child: Column(
//             children: [
//               Text(lbl,
//                   style: const TextStyle(
//                       fontSize: 10.5,
//                       color: Colors.black45,
//                       fontWeight: FontWeight.w600)),
//               const SizedBox(height: 5),
//               Text(val.toString(),
//                   style: TextStyle(
//                       fontSize: 18, fontWeight: FontWeight.w800, color: col)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─── BANNER CAROUSEL ──────────────────────────────────────────────────────────
// class BannerCarousel extends StatelessWidget {
//   const BannerCarousel({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final c = Get.find<RetailerDashboardController>();
//     return Column(
//       children: [
//         SizedBox(
//           height: 190,
//           child: Obx(() {
//             final banners = c.bannerList;
//             return PageView.builder(
//               controller: c.pageController,
//               itemCount: banners.isEmpty ? 1 : banners.length,
//               onPageChanged: (i) => c.currentBanner.value = i,
//               itemBuilder: (_, i) {
//                 final img = banners.isEmpty
//                     ? "assets/images/logo.png"
//                     : banners[i];
//                 return _BannerCard(imagePath: img);
//               },
//             );
//           }),
//         ),
//         const SizedBox(height: 10),
//         Obx(() {
//           final total = c.bannerList.isEmpty ? 1 : c.bannerList.length;
//           return Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: List.generate(total, (i) {
//               final active = c.currentBanner.value == i;
//               return AnimatedContainer(
//                 duration: const Duration(milliseconds: 300),
//                 margin: const EdgeInsets.symmetric(horizontal: 3),
//                 width: active ? 22 : 7,
//                 height: 7,
//                 decoration: BoxDecoration(
//                   color: active ? _kOrange : Colors.grey.withOpacity(0.3),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               );
//             }),
//           );
//         }),
//       ],
//     );
//   }
// }

// class _BannerCard extends StatelessWidget {
//   final String imagePath;
//   const _BannerCard({required this.imagePath});

//   @override
//   Widget build(BuildContext context) {
//     final isNet = imagePath.startsWith("http");
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20),
//         child: isNet
//             ? Image.network(imagePath,
//                 fit: BoxFit.cover,
//                 width: double.infinity,
//                 loadingBuilder: (_, child, prog) => prog == null
//                     ? child
//                     : const Center(child: CircularProgressIndicator()),
//                 errorBuilder: (_, __, ___) => Image.asset(
//                     "assets/images/lock_pe.png",
//                     fit: BoxFit.cover))
//             : Image.asset(imagePath, fit: BoxFit.cover, width: double.infinity),
//       ),
//     );
//   }
// }

// // ─── OPEN NEW KEY ─────────────────────────────────────────────────────────────
// void openNewKey(NewKeyEntry entry, String title) {
//   Get.to(
//     () => NewKeyScreen(entry: entry, title: title),
//     binding: BindingsBuilder(() {
//       Get.put(NewKeyController(entry: entry), tag: entry.name);
//     }),
//   );
// }

// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:ZTSecurity/app/routes/app_routes.dart';
// import 'package:ZTSecurity/modules/customer_listing/customer_listing_v2_page.dart';
// import 'package:ZTSecurity/modules/notifications/notification_page.dart';
// import 'package:ZTSecurity/modules/retailer/Add_new_key/new_key_controller.dart';
// import 'package:ZTSecurity/modules/retailer/Add_new_key/new_key_screen.dart';
// import 'package:ZTSecurity/modules/retailer/dashboard/retailer_dashboard_controller.dart';
// import 'package:ZTSecurity/modules/retailer/key_balance/key_transactions_page.dart';
// import 'package:ZTSecurity/modules/retailer/total_user/key_details_page.dart';

// enum NewKeyEntry { android, running, iphone }

// // ─── GLOBAL COLORS ────────────────────────────────────────────────────────────
// const _kOrange      = Color(0xFFE85D04);
// const _kOrangeLight = Color(0xFFFF7A2F);
// const _kBg          = Color(0xFFFFF5EE);
// const _kCard        = Colors.white;
// const _kNavy        = Color(0xFF0B2A76);

// class RetailerDashboard extends StatefulWidget {
//   const RetailerDashboard({super.key});

//   @override
//   State<RetailerDashboard> createState() => _RetailerDashboardState();
// }

// class _RetailerDashboardState extends State<RetailerDashboard> {
//   @override
//   Widget build(BuildContext context) {
//     final c = Get.put(RetailerDashboardController());

//     return Scaffold(
//       backgroundColor: _kBg,
//       body: RefreshIndicator(
//         color: _kOrange,
//         onRefresh: () => c.refreshAll(),
//         child: CustomScrollView(
//           physics: const AlwaysScrollableScrollPhysics(),
//           slivers: [
//             // ── HEADER (chota) ──────────────────────────────────────────
//             SliverToBoxAdapter(child: _DashHeader(c: c)),

//             // ── BODY ───────────────────────────────────────────────────
//             SliverToBoxAdapter(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 14),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [

//                     // BANNER
//                     const SizedBox(height: 3),
//                     BannerCarousel(),

//                     // ── QUICK ACTIONS (3 cards: Add New Key, Customer List, Add Running Key) ──
//                     // const SizedBox(height: 1),
//                     _SectionLabel("QUICK ACTIONS"),
//                     const SizedBox(height: 1),
//                     _QuickActionsRow(c: c),

//                     // ── ANDROID KEY & RUNNING KEY ──────────────────────
//                     // const SizedBox(height: 1),
//                     // _SectionLabel("ANDROID KEY & RUNNING KEY"),
//                     const SizedBox(height: 1),

//                     Obx(() => _KeyCard(
//                           iconPath: "assets/icons/android_new.svg",
//                           iconBg: const Color(0xFFE6F4EA),
//                           iconStroke: const Color(0xFF1B8A4C),
//                           label: "Android Device",
//                           total: c.androidKeyTotal.value,
//                           active: c.androidKeyActive.value,
//                           lock: c.androidKeyLock.value,
//                           remove: c.androidKeyRemove.value,
//                           pending: c.androidKeyPending.value,
//                         )),
//                     const SizedBox(height: 1),
//                     Obx(() => _KeyCard(
//                           iconPath: "assets/icons/android_new.svg",
//                           iconBg: const Color(0xFFFFF1E6),
//                           iconStroke: _kOrange,
//                           label: "Running Device",
//                           total: c.runningKeyTotal.value,
//                           active: c.runningKeyActive.value,
//                           lock: c.runningKeyLock.value,
//                           remove: c.runningKeyRemove.value,
//                           pending: c.runningKeyPending.value,
//                         )),

//                     // ── 4 STAT CARDS ───────────────────────────────────
//                     const SizedBox(height: 2),
//                     _DeviceKeyStatsRow(c: c),

//                     const SizedBox(height: 0),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── HEADER (CHOTA) ───────────────────────────────────────────────────────────
// class _DashHeader extends StatelessWidget {
//   final RetailerDashboardController c;
//   RetailerDashboardController get controller =>
//     Get.find<RetailerDashboardController>();
//   const _DashHeader({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [_kOrange, _kOrangeLight],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//       ),
//       padding: EdgeInsets.only(
//         top: MediaQuery.of(context).padding.top + 6, // ← chota (12 se 6)
//         left: 14,
//         right: 14,
//         bottom: 10,                                   // ← chota (16 se 10)
//       ),
//       child: Row(
//         children: [
//           // Profile avatar
//           GestureDetector(
//             onTap: () => Get.toNamed(AppRoutes.RETAIL_ACCOUNT_PAGE),
//             child: Obx(() {
//               final img = c.profileImage.value;
//               return CircleAvatar(
//                 radius: 20,                           // ← chota (26 se 20)
//                 backgroundColor: Colors.white.withOpacity(0.25),
//                 backgroundImage: (img.isNotEmpty && img.startsWith("http"))
//                     ? NetworkImage(img)
//                     : const AssetImage("assets/images/profile.png")
//                         as ImageProvider,
//                 child: (img.isEmpty)
//                     ? Text(
//                         c.name.value.isNotEmpty
//                             ? c.name.value[0].toUpperCase()
//                             : "U",
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       )
//                     : null,
//               );
//             }),
//           ),
//           const SizedBox(width: 10),

//           // Name + email
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Obx(() => Text(
//                       "Hi, ${c.name.value}",
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,               // ← chota (19 se 16)
//                         fontWeight: FontWeight.w800,
//                         letterSpacing: 0.2,
//                       ),
//                     )),
//                 const SizedBox(height: 2),
//                 Obx(() => Text(
//                       c.email.value,
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.88),
//                         fontSize: 11,              // ← chota (12.5 se 11)
//                       ),
//                     )),
//               ],
//             ),
//           ),

//           // // Notification bell
//           GestureDetector(
//   onTap: () async {
//     await controller.refreshData();
//   },
//   child: Container(
//     width: 38,
//     height: 38,
//     decoration: BoxDecoration(
//       color: Colors.white.withOpacity(0.18),
//       shape: BoxShape.circle,
//       border: Border.all(
//         color: Colors.white.withOpacity(0.35),
//         width: 1,
//       ),
//     ),
//     child: const Icon(
//       Icons.refresh,
//       color: Colors.white,
//       size: 19,
//     ),
//   ),
// )
//           // Stack(
//           //   alignment: Alignment.topRight,
//           //   children: [
//           //     GestureDetector(
//           //       onTap: () => Get.to(NotificationPage()),
//           //       child: Container(
//           //         width: 38,                        // ← chota (44 se 38)
//           //         height: 38,
//           //         decoration: BoxDecoration(
//           //           color: Colors.white.withOpacity(0.18),
//           //           shape: BoxShape.circle,
//           //           border: Border.all(
//           //               color: Colors.white.withOpacity(0.35), width: 1),
//           //         ),
//           //         child: const Icon(
//           //           Icons.notifications_outlined,
//           //           color: Colors.white,
//           //           size: 19,                       // ← chota (22 se 19)
//           //         ),
//           //       ),
//           //     ),
//           //     Positioned(
//           //       top: 0,
//           //       right: 0,
//           //       child: Container(
//           //         width: 16,
//           //         height: 16,
//           //         decoration: BoxDecoration(
//           //           color: Colors.red.shade600,
//           //           shape: BoxShape.circle,
//           //           border: Border.all(color: Colors.white, width: 1.5),
//           //         ),
//           //         child: const Center(
//           //           child: Text("0",
//           //               style: TextStyle(color: Colors.white, fontSize: 8)),
//           //         ),
//           //       ),
//           //     ),
//           //   ],
//           // ),
//         ],
//       ),
//     );
//   }
// }

// // ─── SECTION LABEL ────────────────────────────────────────────────────────────
// class _SectionLabel extends StatelessWidget {
//   final String text;
//   const _SectionLabel(this.text);

//   @override
//   Widget build(BuildContext context) => Text(
//         text,
//         style: const TextStyle(
//           color: _kOrange,
//           fontSize: 12.5,
//           fontWeight: FontWeight.w800,
//           letterSpacing: 0.7,
//         ),
//       );
// }

// // ─── QUICK ACTIONS (Add New Key | Customer List | Add Running Key) ─────────────
// class _QuickActionsRow extends StatelessWidget {
//   final RetailerDashboardController c;
//   const _QuickActionsRow({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         // Add New Key
//         Expanded(
//           child: _QACard(
//             title: "Add New Key",
//             iconPath: "assets/icons/android_new.svg",
//             iconBg: const Color(0xFFE6F4EA),
//             onTap: () => openNewKey(NewKeyEntry.android, "Add Android Key"),
//           ),
//         ),
//         const SizedBox(width: 10),

//         // ── Customer List (iPhone ki jagah) ──
//         Expanded(
//           child: _QACard(
//             title: "Customer List",
//             iconPath: "assets/icons/total_user.svg",
//             iconBg: const Color(0xFFFFF0E6),
//             onTap: () => Get.to(
//               CustomerListingV2Page(title: "All Customers"),
//               arguments: {"type": "total", "deviceType": "ALL", "key_type": 0},
//             ),
//           ),
//         ),
//         const SizedBox(width: 10),

//         // Add Running Key
//         Expanded(
//           child: _QACard(
//             title: "Add Running Key",
//             iconPath: "assets/icons/android_new.svg",
//             iconBg: const Color(0xFFFFF1E6),
//             onTap: () => openNewKey(NewKeyEntry.running, "Add Running Key"),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _QACard extends StatelessWidget {
//   final String title;
//   final String iconPath;
//   final Color iconBg;
//   final VoidCallback onTap;

//   const _QACard({
//     required this.title,
//     required this.iconPath,
//     required this.iconBg,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 108,
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: const Color(0xFFFFE0CC), width: 1),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.orange.withOpacity(0.07),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               width: 48,
//               height: 48,
//               decoration: BoxDecoration(
//                 color: iconBg,
//                 borderRadius: BorderRadius.circular(14),
//               ),
//               child: Center(
//                 child: SvgPicture.asset(iconPath, width: 28, height: 28),
//               ),
//             ),
//             const SizedBox(height: 10),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 fontSize: 11.5,
//                 fontWeight: FontWeight.w700,
//                 color: _kNavy,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── KEY STAT CARD ────────────────────────────────────────────────────────────
// class _KeyCard extends StatelessWidget {
//   final String iconPath;
//   final Color iconBg;
//   final Color iconStroke;
//   final String label;
//   final int total;
//   final int active;
//   final int lock;
//   final int remove;
//   final int pending;

//   const _KeyCard({
//     required this.iconPath,
//     required this.iconBg,
//     required this.iconStroke,
//     required this.label,
//     required this.total,
//     required this.active,
//     required this.lock,
//     required this.remove,
//     required this.pending,
//   });

//   Map<String, dynamic> _listArgs(String statusType) {
//     int keyType = label == "Android Key" ? 1 : 2;
//     return {"type": statusType.toLowerCase(), "key_type": keyType};
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: const Color(0xFFFFE0CC), width: 1),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.orange.withOpacity(0.07),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 36,
//                 height: 36,
//                 decoration: BoxDecoration(
//                   color: iconBg,
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(
//                       color: iconStroke.withOpacity(0.35), width: 1.2),
//                 ),
//                 child: Center(
//                   child: SvgPicture.asset(iconPath, width: 20, height: 20),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Text(
//                 label,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w800,
//                   color: _kNavy,
//                 ),
//               ),
//               const Spacer(),
//               Text(
//                 total.toString(),
//                 style: const TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.w900,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 8),
//           Container(
//             padding: const EdgeInsets.symmetric(vertical: 6),
//             decoration: BoxDecoration(
//               color: const Color(0xFFF8F9FF),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Row(
//               children: [
//                 _sub("Active", active, const Color(0xFF1B8A4C), () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("ACTIVE"));
//                 }),
//                 _sub("Lock", lock, _kOrange, () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("LOCK"));
//                 }),
//                 _sub("Remove", remove, const Color(0xFFD32F2F), () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("REMOVE"));
//                 }),
//                 _sub("Pending", pending, const Color(0xFF2D5BE3), () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("PENDING"));
//                 }),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _sub(String lbl, int val, Color col, VoidCallback onTap) {
//     return Expanded(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(8),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 4),
//           child: Column(
//             children: [
//               Text(lbl,
//                   style: const TextStyle(
//                       fontSize: 10.5,
//                       color: Colors.black45,
//                       fontWeight: FontWeight.w600)),
//               const SizedBox(height: 5),
//               Text(val.toString(),
//                   style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w800,
//                       color: col)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─── 4 STAT CARDS ─────────────────────────────────────────────────────────────
// class _DeviceKeyStatsRow extends StatelessWidget {
//   final RetailerDashboardController c;
//   const _DeviceKeyStatsRow({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     return Obx(() => Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/android2.svg",
//                 iconBg: const Color(0xFFEAF7ED),
//                 label: "Key\nBalance",
//                 value: c.keyBalance.value.toString(),
//                 valueColor: const Color(0xFF0E8345),
//                 borderColor: const Color(0xFFB2DFCA),
//                 onTap: () => Get.to(KeyTransactionsPage()),
//               ),
//             ),
//             const SizedBox(width: 7),
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/android_new.svg",
//                 iconBg: const Color(0xFFFFF1E6),
//                 label: "Used\nKey",
//                 value: (c.androidKeyTotal.value + c.runningKeyTotal.value).toString(),
//                 valueColor: _kOrange,
//                 borderColor: const Color(0xFFFFD0B0),
//                 onTap: () => Get.to(
//                   CustomerListingV2Page(title: "Used Keys"),
//                   arguments: {"type": "total", "deviceType": "ALL", "key_type": 0},
//                 ),
//               ),
//             ),
//             const SizedBox(width: 7),
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/total_user.svg",
//                 iconBg: const Color(0xFFE8F0FF),
//                 label: "Total\nDevices",
//                 value: c.totalUsers.value.toString(),
//                 valueColor: const Color(0xFF2D5BE3),
//                 borderColor: const Color(0xFFB8CCFF),
//                 onTap: () => Get.to(
//                   CustomerListingV2Page(title: "Total Devices"),
//                   arguments: {"type": "active_pending", "deviceType": "ALL", "key_type": 0},
//                 ),
//               ),
//             ),
//             const SizedBox(width: 7),
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/active_user.svg",
//                 iconBg: const Color(0xFFE6F4EA),
//                 label: "Active\nDevices",
//                 value: c.activeUsers.value.toString(),
//                 valueColor: const Color(0xFF1B8A4C),
//                 borderColor: const Color(0xFFB2DFCA),
//                 onTap: () => Get.to(
//                   CustomerListingV2Page(title: "Active Devices"),
//                   arguments: {"type": "active", "deviceType": "ALL", "key_type": 0},
//                 ),
//               ),
//             ),
//           ],
//         ));
//   }
// }

// class _StatCard extends StatelessWidget {
//   final String iconPath;
//   final Color iconBg;
//   final String label;
//   final String value;
//   final Color valueColor;
//   final Color borderColor;
//   final VoidCallback onTap;

//   const _StatCard({
//     required this.iconPath,
//     required this.iconBg,
//     required this.label,
//     required this.value,
//     required this.valueColor,
//     required this.borderColor,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: borderColor, width: 1.2),
//           boxShadow: [
//             BoxShadow(
//               color: valueColor.withOpacity(0.08),
//               blurRadius: 8,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         padding: const EdgeInsets.all(9),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   width: 28,
//                   height: 28,
//                   decoration: BoxDecoration(
//                     color: iconBg,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child:
//                       Center(child: SvgPicture.asset(iconPath, width: 16, height: 16)),
//                 ),
//                 Icon(Icons.arrow_outward_rounded,
//                     size: 12, color: valueColor.withOpacity(0.6)),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Text(value,
//                 style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.w900,
//                     color: valueColor,
//                     height: 1)),
//             const SizedBox(height: 3),
//             Text(label,
//                 style: const TextStyle(
//                     fontSize: 9.5,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.black54,
//                     height: 1.2)),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── BANNER CAROUSEL ──────────────────────────────────────────────────────────
// class BannerCarousel extends StatelessWidget {
//   const BannerCarousel({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final c = Get.find<RetailerDashboardController>();
//     return Column(
//       children: [
//         SizedBox(
//           height: 190,
//           child: Obx(() {
//             final banners = c.bannerList;
//             return PageView.builder(
//               controller: c.pageController,
//               itemCount: banners.isEmpty ? 1 : banners.length,
//               onPageChanged: (i) => c.currentBanner.value = i,
//               itemBuilder: (_, i) {
//                 final img =
//                     banners.isEmpty ? "assets/images/logo.png" : banners[i];
//                 return _BannerCard(imagePath: img);
//               },
//             );
//           }),
//         ),
//         const SizedBox(height: 10),
//         Obx(() {
//           final total = c.bannerList.isEmpty ? 1 : c.bannerList.length;
//           return Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: List.generate(total, (i) {
//               final active = c.currentBanner.value == i;
//               return AnimatedContainer(
//                 duration: const Duration(milliseconds: 300),
//                 margin: const EdgeInsets.symmetric(horizontal: 3),
//                 width: active ? 22 : 7,
//                 height: 7,
//                 decoration: BoxDecoration(
//                   color: active ? _kOrange : Colors.grey.withOpacity(0.3),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               );
//             }),
//           );
//         }),
//       ],
//     );
//   }
// }

// class _BannerCard extends StatelessWidget {
//   final String imagePath;
//   const _BannerCard({required this.imagePath});

//   @override
//   Widget build(BuildContext context) {
//     final isNet = imagePath.startsWith("http");
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20),
//         child: isNet
//             ? Image.network(imagePath,
//                 fit: BoxFit.cover,
//                 width: double.infinity,
//                 loadingBuilder: (_, child, prog) =>
//                     prog == null ? child : const Center(child: CircularProgressIndicator()),
//                 errorBuilder: (_, __, ___) =>
//                     Image.asset("assets/images/logo.png", fit: BoxFit.cover))
//             : Image.asset(imagePath, fit: BoxFit.cover, width: double.infinity),
//       ),
//     );
//   }
// }

// // ─── OPEN NEW KEY ─────────────────────────────────────────────────────────────
// void openNewKey(NewKeyEntry entry, String title) {
//   Get.to(
//     () => NewKeyScreen(entry: entry, title: title),
//     binding: BindingsBuilder(() {
//       Get.put(NewKeyController(entry: entry), tag: entry.name);
//     }),
//   );
// }

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:ZTSecurity/app/routes/app_routes.dart';
// import 'package:ZTSecurity/modules/customer_listing/customer_listing_v2_page.dart';
// import 'package:ZTSecurity/modules/notifications/notification_page.dart';
// import 'package:ZTSecurity/modules/retailer/Add_new_key/new_key_controller.dart';
// import 'package:ZTSecurity/modules/retailer/Add_new_key/new_key_screen.dart';
// import 'package:ZTSecurity/modules/retailer/dashboard/retailer_dashboard_controller.dart';
// import 'package:ZTSecurity/modules/retailer/key_balance/key_transactions_page.dart';
// import 'package:ZTSecurity/modules/retailer/total_user/key_details_page.dart';

// enum NewKeyEntry { android, running, iphone }

// // ─── GLOBAL COLORS ────────────────────────────────────────────
// // const _kOrange      = Color(0xFFE85D04);
// // const _kOrangeLight = Color(0xFFFF7A2F);
// // const _kBg          = Color(0xFFFFF5EE);
// // const _kCard        = Colors.white;
// // const _kNavy        = Color(0xFF0B2A76);
// const _kOrange      = Color(0xFF1565C0); // was E85D04 → now Blue
// const _kOrangeLight = Color(0xFF4A90D9); // was FF7A2F → now Light Blue
// const _kBg          = Color(0xFFFFFFFF); // was FFF5EE → now White
// const _kCard        = Colors.white;      // same
// const _kNavy        = Color(0xFF0B3D91); // was 0B2A76 → now Navy Blue
// // ─────────────────────────────────────────────────────────────

// class RetailerDashboard extends StatefulWidget {
//   const RetailerDashboard({super.key});

//   @override
//   State<RetailerDashboard> createState() => _RetailerDashboardState();
// }

// class _RetailerDashboardState extends State<RetailerDashboard> {
//   @override
//   Widget build(BuildContext context) {
//     final c = Get.find<RetailerDashboardController>();

//     return Scaffold(
//       backgroundColor: _kBg,
//       body: RefreshIndicator(
//         color: _kOrange,
//         onRefresh: () => c.refreshAll(),
//         child: CustomScrollView(
//           physics: const AlwaysScrollableScrollPhysics(),
//           slivers: [
//             SliverToBoxAdapter(child: _DashHeader(c: c)),
//             SliverToBoxAdapter(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 14.w),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(height: 1.h),
//                     BannerCarousel(),
//                     _SectionLabel("QUICK ACTIONS"),
//                     SizedBox(height: 1.h),
//                     _QuickActionsRow(c: c),
//                     SizedBox(height: 1.h),
//                     Obx(() => _KeyCard(
//                           iconPath: "assets/icons/android_new.svg",
//                           iconBg: const Color(0xFFE6F4EA),
//                           iconStroke: const Color(0xFF1B8A4C),
//                           label: "Android Device",
//                           total: c.androidKeyTotal.value,
//                           active: c.androidKeyActive.value,
//                           lock: c.androidKeyLock.value,
//                           remove: c.androidKeyRemove.value,
//                           pending: c.androidKeyPending.value,
//                           // keyType: 1,
//                         )),
//                     SizedBox(height: 1.h),
//                     Obx(() => _KeyCard(
//                           iconPath: "assets/icons/android_new.svg",
//                           iconBg: const Color(0xFFFFF1E6),
//                           iconStroke: _kOrange,
//                           label: "Running Device",
//                           total: c.runningKeyTotal.value,
//                           active: c.runningKeyActive.value,
//                           lock: c.runningKeyLock.value,
//                           remove: c.runningKeyRemove.value,
//                           pending: c.runningKeyPending.value,
//                           // keyType: 2,
//                         )),
//                     SizedBox(height: 2.h),
//                     _DeviceKeyStatsRow(c: c),
//                     SizedBox(height: 10.h),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── HEADER ───────────────────────────────────────────────────
// class _DashHeader extends StatelessWidget {
//   final RetailerDashboardController c;
//   RetailerDashboardController get controller =>
//       Get.find<RetailerDashboardController>();
//   const _DashHeader({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     final top = MediaQuery.of(context).padding.top;

//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [_kOrange, _kOrangeLight],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//       ),
//       padding: EdgeInsets.only(
//         top: top + 6.h,
//         left: 14.w,
//         right: 14.w,
//         bottom: 6.h,
//       ),
//       child: Row(
//         children: [
//           // Profile avatar
//           GestureDetector(
//             onTap: () => Get.toNamed(AppRoutes.RETAIL_ACCOUNT_PAGE),
//             child: Obx(() {
//               final img = c.profileImage.value;
//               return CircleAvatar(
//                 radius: 20.r,
//                 backgroundColor: Colors.white.withOpacity(0.25),
//                 backgroundImage: (img.isNotEmpty && img.startsWith("http"))
//                     ? NetworkImage(img)
//                     : const AssetImage("assets/images/profile.png")
//                         as ImageProvider,
//                 child: img.isEmpty
//                     ? Text(
//                         c.name.value.isNotEmpty
//                             ? c.name.value[0].toUpperCase()
//                             : "U",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16.sp,
//                         ),
//                       )
//                     : null,
//               );
//             }),
//           ),
//           SizedBox(width: 10.w),

//           // Name + email
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Obx(() => Text(
//                       "Hi, ${c.name.value}",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 16.sp,
//                         fontWeight: FontWeight.w800,
//                         letterSpacing: 0.2,
//                       ),
//                     )),
//                 SizedBox(height: 2.h),
//                 Obx(() => Text(
//                       c.email.value,
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.88),
//                         fontSize: 11.sp,
//                       ),
//                     )),
//               ],
//             ),
//           ),

//           // Refresh button
//           GestureDetector(
//             onTap: () async => await controller.refreshData(),
//             child: Container(
//               width: 38.w,
//               height: 38.w,
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.18),
//                 shape: BoxShape.circle,
//                 border: Border.all(
//                   color: Colors.white.withOpacity(0.35),
//                   width: 1,
//                 ),
//               ),
//               child: Icon(
//                 Icons.refresh,
//                 color: Colors.white,
//                 size: 19.sp,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── SECTION LABEL ────────────────────────────────────────────
// class _SectionLabel extends StatelessWidget {
//   final String text;
//   const _SectionLabel(this.text);

//   @override
//   Widget build(BuildContext context) => Text(
//         text,
//         style: TextStyle(
//           color: _kOrange,
//           fontSize: 12.5.sp,
//           fontWeight: FontWeight.w800,
//           letterSpacing: 0.7,
//         ),
//       );
// }

// // ─── QUICK ACTIONS ────────────────────────────────────────────
// class _QuickActionsRow extends StatelessWidget {
//   final RetailerDashboardController c;
//   const _QuickActionsRow({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: _QACard(
//             title: "Add New Key",
//             iconPath: "assets/icons/android_new.svg",
//             iconBg: const Color(0xFFE6F4EA),
//             onTap: () => openNewKey(NewKeyEntry.android, "Add Android Key"),
//           ),
//         ),
//         SizedBox(width: 10.w),
//         Expanded(
//           child: _QACard(
//             title: "Customer List",
//             iconPath: "assets/icons/total_user.svg",
//             iconBg: const Color(0xFFFFF0E6),
//             onTap: () => Get.to(
//               CustomerListingV2Page(title: "All Customers"),
//               arguments: {"type": "total", "deviceType": "ALL", "key_type": 0},
//             ),
//           ),
//         ),
//         SizedBox(width: 10.w),
//         Expanded(
//           child: _QACard(
//             title: "Add Running Key",
//             iconPath: "assets/icons/android_new.svg",
//             iconBg: const Color(0xFFFFF1E6),
//             onTap: () => openNewKey(NewKeyEntry.running, "Add Running Key"),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _QACard extends StatelessWidget {
//   final String title;
//   final String iconPath;
//   final Color iconBg;
//   final VoidCallback onTap;

//   const _QACard({
//     required this.title,
//     required this.iconPath,
//     required this.iconBg,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//   return GestureDetector(
//     onTap: onTap,
//     child: Container(
//       constraints: BoxConstraints(
//         minHeight: 80.h,
//       ),

//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(16.r),
//         border: Border.all(
//           color: const Color(0xFFFFE0CC),
//           width: 1,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.orange.withOpacity(0.07),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),

//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         mainAxisSize: MainAxisSize.min,
//         children: [

//           SizedBox(height: 5.h),

//           Container(
//             width: 42.w,
//             height: 38.w,
//             decoration: BoxDecoration(
//               color: iconBg,
//               borderRadius: BorderRadius.circular(14.r),
//             ),
//             child: Center(
//               child: SvgPicture.asset(
//                 iconPath,
//                 width: 28.w,
//                 height: 28.w,
//               ),
//             ),
//           ),

//           SizedBox(height: 6.h),

//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 4.w),
//             child: Text(
//               title,
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 11.5.sp,
//                 fontWeight: FontWeight.w700,
//                 color: _kNavy,
//               ),
//             ),
//           ),

//           SizedBox(height: 6.h),
//         ],
//       ),
//     ),
//   );
// }
// }

// // ─── KEY CARD ─────────────────────────────────────────────────
// class _KeyCard extends StatelessWidget {
//   final String iconPath;
//   final Color iconBg;
//   final Color iconStroke;
//   final String label;
//   final int total, active, lock, remove, pending;

//   const _KeyCard({
//     required this.iconPath,
//     required this.iconBg,
//     required this.iconStroke,
//     required this.label,
//     required this.total,
//     required this.active,
//     required this.lock,
//     required this.remove,
//     required this.pending,
//   });

//   // Map<String, dynamic> _listArgs(String statusType) {
//   //   int keyType = label == "Android Key" ? 1 : 2;
//   //   return {"type": statusType.toLowerCase(), "key_type": keyType};
//   // }
//  Map<String, dynamic> _listArgs(String statusType) {
//   final int keyType = label == "Android Device" ? 1 : 2;

//   return {
//     "type": statusType.toLowerCase(),
//     "deviceType": label == "Android Device" ? "ANDROID" : "RUNNING",
//     "key_type": keyType,
//   };
  
 
 
//  }
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(18.r),
//         border: Border.all(color: const Color(0xFFFFE0CC), width: 1),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.orange.withOpacity(0.07),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 36.w,
//                 height: 30.w,
//                 decoration: BoxDecoration(
//                   color: iconBg,
//                   borderRadius: BorderRadius.circular(10.r),
//                   border: Border.all(
//                       color: iconStroke.withOpacity(0.35), width: 1.2),
//                 ),
//                 child: Center(
//                   child: SvgPicture.asset(
//                     iconPath,
//                     width: 20.w,
//                     height: 20.w,
//                   ),
//                 ),
//               ),
//               SizedBox(width: 10.w),
//               Text(
//                 label,
//                 style: TextStyle(
//                   fontSize: 16.sp,
//                   fontWeight: FontWeight.w800,
//                   color: _kNavy,
//                 ),
//               ),
//               const Spacer(),
//               Text(
//                 total.toString(),
//                 style: TextStyle(
//                   fontSize: 22.sp,
//                   fontWeight: FontWeight.w900,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 8.h),
//           Container(
//             padding: EdgeInsets.symmetric(vertical: 4.h),
//             decoration: BoxDecoration(
//               color: const Color(0xFFFFF8F5),
//               borderRadius: BorderRadius.circular(12.r),
//             ),
//             child: Row(
//               children: [
//                 _sub("Active", active, const Color(0xFF1B8A4C), () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("ACTIVE"));
//                 }),
//                 _sub("Lock", lock, _kOrange, () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("LOCK"));
//                 }),
//                 _sub("Remove", remove, const Color(0xFFD32F2F), () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("REMOVE"));
//                 }),
//                 _sub("Pending", pending, const Color.fromARGB(255, 184, 134, 11), () {
//                   Get.to(() => CustomerListingV2Page(),
//                       arguments: _listArgs("PENDING"));
//                 }),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _sub(String lbl, int val, Color col, VoidCallback onTap) {
//     return Expanded(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(8.r),
//         child: Padding(
//           padding: EdgeInsets.symmetric(vertical: 4.h),
//           child: Column(
//             children: [
//               Text(lbl,
//                   style: TextStyle(
//                     fontSize: 10.5.sp,
//                     color: Colors.black45,
//                     fontWeight: FontWeight.w600,
//                   )),
//               SizedBox(height: 5.h),
//               Text(val.toString(),
//                   style: TextStyle(
//                     fontSize: 18.sp,
//                     fontWeight: FontWeight.w800,
//                     color: col,
//                   )),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─── 4 STAT CARDS ─────────────────────────────────────────────
// class _DeviceKeyStatsRow extends StatelessWidget {
//   final RetailerDashboardController c;
//   const _DeviceKeyStatsRow({required this.c});

//   @override
//   Widget build(BuildContext context) {
//     return Obx(() => Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/android2.svg",
//                 iconBg: const Color(0xFFEAF7ED),
//                 label: "Key\nBalance",
//                 value: c.keyBalance.value.toString(),
//                 valueColor: const Color(0xFF0E8345),
//                 borderColor: const Color(0xFFB2DFCA),
//                 onTap: () => Get.to(KeyTransactionsPage()),
//               ),
//             ),
//             SizedBox(width: 7.w),
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/android_new.svg",
//                 iconBg: const Color(0xFFFFF1E6),
//                 label: "Used\nKey",
//                 value: (c.androidKeyTotal.value + c.runningKeyTotal.value)
//                     .toString(),
//                 valueColor: _kOrange,
//                 borderColor: const Color(0xFFFFD0B0),
//                 onTap: () => Get.to(
//                   CustomerListingV2Page(title: "Used Keys"),
//                   arguments: {
//                     "type": "total",
//                     "deviceType": "ALL",
//                     "key_type": 0
//                   },
//                 ),
//               ),
//             ),
//             SizedBox(width: 7.w),
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/total_user.svg",
//                 iconBg: const Color(0xFFE8F0FF),
//                 label: "Total\nDevices",
//                 value: c.totalUsers.value.toString(),
//                 valueColor: const Color(0xFF2D5BE3),
//                 borderColor: const Color(0xFFB8CCFF),
//                 onTap: () => Get.to(
//                   CustomerListingV2Page(title: "Total Devices"),
//                   arguments: {
//                     "type": "active_pending",
//                     "deviceType": "ALL",
//                     "key_type": 0
//                   },
//                 ),
//               ),
//             ),
//             SizedBox(width: 7.w),
//             Expanded(
//               child: _StatCard(
//                 iconPath: "assets/icons/active_user.svg",
//                 iconBg: const Color(0xFFE6F4EA),
//                 label: "Active\nDevices",
//                 value: c.activeUsers.value.toString(),
//                 valueColor: const Color(0xFF1B8A4C),
//                 borderColor: const Color(0xFFB2DFCA),
//                 onTap: () => Get.to(
//                   CustomerListingV2Page(title: "Active Devices"),
//                   arguments: {
//                     "type": "active",
//                     "deviceType": "ALL",
//                     "key_type": 0
//                   },
//                 ),
//               ),
//             ),
//           ],
//         ));
//   }
// }

// class _StatCard extends StatelessWidget {
//   final String iconPath;
//   final Color iconBg;
//   final String label;
//   final String value;
//   final Color valueColor;
//   final Color borderColor;
//   final VoidCallback onTap;

//   const _StatCard({
//     required this.iconPath,
//     required this.iconBg,
//     required this.label,
//     required this.value,
//     required this.valueColor,
//     required this.borderColor,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//           color: _kCard,
//           borderRadius: BorderRadius.circular(14.r),
//           border: Border.all(color: borderColor, width: 1.2),
//           boxShadow: [
//             BoxShadow(
//               color: valueColor.withOpacity(0.08),
//               blurRadius: 8,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         padding: EdgeInsets.all(4.w),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   width: 28.w,
//                   height: 28.w,
//                   decoration: BoxDecoration(
//                     color: iconBg,
//                     borderRadius: BorderRadius.circular(8.r),
//                   ),
//                   child: Center(
//                     child: SvgPicture.asset(
//                       iconPath,
//                       width: 16.w,
//                       height: 16.w,
//                     ),
//                   ),
//                 ),
//                 Icon(Icons.arrow_outward_rounded,
//                     size: 12.sp,
//                     color: valueColor.withOpacity(0.6)),
//               ],
//             ),
//             SizedBox(height: 8.h),
//             Text(value,
//                 style: TextStyle(
//                   fontSize: 20.sp,
//                   fontWeight: FontWeight.w900,
//                   color: valueColor,
//                   height: 1,
//                 )),
//             SizedBox(height: 3.h),
//             Text(label,
//                 style: TextStyle(
//                   fontSize: 9.5.sp,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black54,
//                   height: 1.2,
//                 )),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── BANNER CAROUSEL ──────────────────────────────────────────
// class BannerCarousel extends StatelessWidget {
//   const BannerCarousel({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final c = Get.find<RetailerDashboardController>();

//     return Column(
//       children: [
//         SizedBox(
//           height: 190.h,
//           child: Obx(() {
//             final banners = c.bannerList;
//             return PageView.builder(
//               controller: c.pageController,
//               itemCount: banners.isEmpty ? 1 : banners.length,
//               onPageChanged: (i) => c.currentBanner.value = i,
//               itemBuilder: (_, i) {
//                 final img =
//                     banners.isEmpty ? "assets/images/logo.png" : banners[i];
//                 return _BannerCard(imagePath: img);
//               },
//             );
//           }),
//         ),
//         SizedBox(height: 10.h),
//         Obx(() {
//           final total = c.bannerList.isEmpty ? 1 : c.bannerList.length;
//           return Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: List.generate(total, (i) {
//               final active = c.currentBanner.value == i;
//               return AnimatedContainer(
//                 duration: const Duration(milliseconds: 300),
//                 margin: EdgeInsets.symmetric(horizontal: 3.w),
//                 width: active ? 22.w : 7.w,
//                 height: 7.h,
//                 decoration: BoxDecoration(
//                   color: active ? _kOrange : Colors.grey.withOpacity(0.3),
//                   borderRadius: BorderRadius.circular(10.r),
//                 ),
//               );
//             }),
//           );
//         }),
//       ],
//     );
//   }
// }

// class _BannerCard extends StatelessWidget {
//   final String imagePath;
//   const _BannerCard({required this.imagePath});

//   @override
//   Widget build(BuildContext context) {
//     final isNet = imagePath.startsWith("http");
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20.r),
//         child: isNet
//             ? Image.network(
//                 imagePath,
//                 fit: BoxFit.cover,
//                 width: double.infinity,
//                 loadingBuilder: (_, child, prog) => prog == null
//                     ? child
//                     : const Center(
//                         child: CircularProgressIndicator(color: _kOrange)),
//                 errorBuilder: (_, __, ___) =>
//                     Image.asset("assets/images/logo.png", fit: BoxFit.cover),
//               )
//             : Image.asset(imagePath, fit: BoxFit.cover, width: double.infinity),
//       ),
//     );
//   }
// }

// // ─── OPEN NEW KEY ─────────────────────────────────────────────
// void openNewKey(NewKeyEntry entry, String title) {
//   Get.to(
//     () => NewKeyScreen(entry: entry, title: title),
//     binding: BindingsBuilder(() {
//       Get.put(NewKeyController(entry: entry), tag: entry.name);
//     }),
//   );
// }

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:ZTSecurity/app/routes/app_routes.dart';
import 'package:ZTSecurity/modules/customer_listing/customer_listing_v2_page.dart';
import 'package:ZTSecurity/modules/notifications/notification_page.dart';
import 'package:ZTSecurity/modules/retailer/Add_new_key/new_key_controller.dart';
import 'package:ZTSecurity/modules/retailer/Add_new_key/new_key_screen.dart';
import 'package:ZTSecurity/modules/retailer/dashboard/retailer_dashboard_controller.dart';
import 'package:ZTSecurity/modules/retailer/key_balance/key_transactions_page.dart';
import 'package:ZTSecurity/modules/retailer/total_user/key_details_page.dart';

enum NewKeyEntry { android, running, iphone }

// ─── GLOBAL COLOR TOKENS ──────────────────────────────────────
// Screenshot se liya gaya dark navy blue theme
const _kBg            = Color(0xFF0B2A76); // Dark navy background
const _kCard          = Color(0xFF1A3D8F); // Medium navy card
const _kCardDark      = Color(0xFF0D2260); // Darker card variant
const _kCardInner     = Color(0xFF1E4799); // Inner card / sub-section bg
const _kNavy          = Color(0xFF0B2A76); // Dark navy (base)

const _kPrimary       = Color(0xFF4A9EDB); // Cyan-blue (accent)
const _kPrimaryLight  = Color(0xFF6BB8E8); // Light cyan-blue

const _kText          = Color(0xFFFFFFFF); // White text
const _kTextSoft      = Color(0xFFB8CEF0); // Soft blue-white text
const _kMuted         = Color(0xFF7A9CC8); // Muted blue text

const _kBorder        = Color(0xFF1E4799); // Card border
const _kBorderLight   = Color(0xFF2A5BAD); // Lighter border

const _kSuccess       = Color(0xFF16A34A); // Green — Active
const _kWarning       = Color(0xFFF59E0B); // Yellow — Pending
const _kDanger        = Color(0xFFDC2626); // Red — Remove
const _kLock          = Color(0xFFE85D04); // Orange — Lock

// Quick action icon backgrounds (slightly lighter navy)
const _kIconBgGreen   = Color(0xFF1B4D3E); // Green tint
const _kIconBgOrange  = Color(0xFF4A2000); // Orange tint
const _kIconBgBlue    = Color(0xFF0D2E6E); // Blue tint

// Stat card value colors (same as screenshot)
const _kValGreen      = Color(0xFF4ADE80); // Bright green value
const _kValOrange     = Color(0xFFFB923C); // Bright orange value
const _kValBlue       = Color(0xFF60A5FA); // Bright blue value
const _kValCyan       = Color(0xFF22D3EE); // Cyan value

// Legacy aliases (used internally)
const _kOrange        = _kLock;
const _kOrangeLight   = Color(0xFFFF7A2F);
// ─────────────────────────────────────────────────────────────

class RetailerDashboard extends StatefulWidget {
  const RetailerDashboard({super.key});

  @override
  State<RetailerDashboard> createState() => _RetailerDashboardState();
}

class _RetailerDashboardState extends State<RetailerDashboard> {
  @override
  Widget build(BuildContext context) {
    final c = Get.find<RetailerDashboardController>();

    return Scaffold(
      backgroundColor: _kBg,
      body: RefreshIndicator(
        color: _kPrimary,
        onRefresh: () => c.refreshAll(),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _DashHeader(c: c)),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 1.h),
                    BannerCarousel(),
                    _SectionLabel("QUICK ACTIONS"),
                    SizedBox(height: 1.h),
                    _QuickActionsRow(c: c),
                    SizedBox(height: 1.h),
                    Obx(() => _KeyCard(
                          iconPath: "assets/icons/android_new.svg",
                          iconBg: _kIconBgGreen,
                          iconStroke: _kSuccess,
                          label: "Android Device",
                          total: c.androidKeyTotal.value,
                          active: c.androidKeyActive.value,
                          lock: c.androidKeyLock.value,
                          remove: c.androidKeyRemove.value,
                          pending: c.androidKeyPending.value,
                        )),
                    SizedBox(height: 1.h),
                    Obx(() => _KeyCard(
                          iconPath: "assets/icons/android_new.svg",
                          iconBg: _kIconBgOrange,
                          iconStroke: _kLock,
                          label: "Running Device",
                          total: c.runningKeyTotal.value,
                          active: c.runningKeyActive.value,
                          lock: c.runningKeyLock.value,
                          remove: c.runningKeyRemove.value,
                          pending: c.runningKeyPending.value,
                        )),
                    SizedBox(height: 2.h),
                    _DeviceKeyStatsRow(c: c),
                    SizedBox(height: 10.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── HEADER ───────────────────────────────────────────────────
class _DashHeader extends StatelessWidget {
  final RetailerDashboardController c;
  RetailerDashboardController get controller =>
      Get.find<RetailerDashboardController>();
  const _DashHeader({required this.c});

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0B2A76), Color(0xFF1A3D8F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: EdgeInsets.only(
        top: top + 6.h,
        left: 14.w,
        right: 14.w,
        bottom: 6.h,
      ),
      child: Row(
        children: [
          // Profile avatar
          GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.RETAIL_ACCOUNT_PAGE),
            child: Obx(() {
              final img = c.profileImage.value;
              return CircleAvatar(
                radius: 20.r,
                backgroundColor: Colors.white.withOpacity(0.25),
                backgroundImage: (img.isNotEmpty && img.startsWith("http"))
                    ? NetworkImage(img)
                    : const AssetImage("assets/images/profile.png")
                        as ImageProvider,
                child: img.isEmpty
                    ? Text(
                        c.name.value.isNotEmpty
                            ? c.name.value[0].toUpperCase()
                            : "U",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      )
                    : null,
              );
            }),
          ),
          SizedBox(width: 10.w),

          // Name + email
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() => Text(
                      "Hi, ${c.name.value}",
                      style: TextStyle(
                        color: _kText,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    )),
                SizedBox(height: 2.h),
                Obx(() => Text(
                      c.email.value,
                      style: TextStyle(
                        color: _kTextSoft,
                        fontSize: 11.sp,
                      ),
                    )),
              ],
            ),
          ),

          // Notification bell
          GestureDetector(
            onTap: () => Get.to(() => NotificationPage()),
            child: Stack(
              children: [
                Container(
                  width: 38.w,
                  height: 38.w,
                  decoration: BoxDecoration(
                    color: _kPrimary.withOpacity(0.25),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _kPrimary.withOpacity(0.5),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    Icons.notifications_none_rounded,
                    color: _kText,
                    size: 20.sp,
                  ),
                ),
                Positioned(
                  top: 2,
                  right: 2,
                  child: Container(
                    width: 14.w,
                    height: 14.w,
                    decoration: const BoxDecoration(
                      color: _kDanger,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        "0",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 8.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── SECTION LABEL ────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.only(top: 14.h, bottom: 8.h),
        child: Text(
          text,
          style: TextStyle(
            color: _kTextSoft,
            fontSize: 11.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
      );
}

// ─── QUICK ACTIONS ────────────────────────────────────────────
class _QuickActionsRow extends StatelessWidget {
  final RetailerDashboardController c;
  const _QuickActionsRow({required this.c});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _QACard(
            title: "Add New Key",
            iconPath: "assets/icons/android_new.svg",
            iconBg: _kIconBgGreen,
            onTap: () => openNewKey(NewKeyEntry.android, "Add Android Key"),
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: _QACard(
            title: "Customer List",
            iconPath: "assets/icons/total_user.svg",
            iconBg: _kIconBgBlue,
            onTap: () => Get.to(
              CustomerListingV2Page(title: "All Customers"),
              arguments: {"type": "total", "deviceType": "ALL", "key_type": 0},
            ),
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: _QACard(
            title: "Add Running Key",
            iconPath: "assets/icons/android_new.svg",
            iconBg: _kIconBgOrange,
            onTap: () => openNewKey(NewKeyEntry.running, "Add Running Key"),
          ),
        ),
      ],
    );
  }
}

class _QACard extends StatelessWidget {
  final String title;
  final String iconPath;
  final Color iconBg;
  final VoidCallback onTap;

  const _QACard({
    required this.title,
    required this.iconPath,
    required this.iconBg,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(minHeight: 80.h),
        decoration: BoxDecoration(
          color: _kCard,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: _kBorderLight, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 5.h),
            Container(
              width: 42.w,
              height: 38.w,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Center(
                child: SvgPicture.asset(
                  iconPath,
                  width: 28.w,
                  height: 28.w,
                  colorFilter: const ColorFilter.mode(
                    _kPrimary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            SizedBox(height: 6.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11.5.sp,
                  fontWeight: FontWeight.w700,
                  color: _kText,
                ),
              ),
            ),
            SizedBox(height: 6.h),
          ],
        ),
      ),
    );
  }
}

// ─── KEY CARD ─────────────────────────────────────────────────
class _KeyCard extends StatelessWidget {
  final String iconPath;
  final Color iconBg;
  final Color iconStroke;
  final String label;
  final int total, active, lock, remove, pending;

  const _KeyCard({
    required this.iconPath,
    required this.iconBg,
    required this.iconStroke,
    required this.label,
    required this.total,
    required this.active,
    required this.lock,
    required this.remove,
    required this.pending,
  });

  Map<String, dynamic> _listArgs(String statusType) {
    final int keyType = label == "Android Device" ? 1 : 2;
    return {
      "type": statusType.toLowerCase(),
      "deviceType": label == "Android Device" ? "ANDROID" : "RUNNING",
      "key_type": keyType,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: _kBorderLight, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      child: Column(
        children: [
          // Header row
          Row(
            children: [
              Container(
                width: 36.w,
                height: 30.w,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                      color: iconStroke.withOpacity(0.35), width: 1.2),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    iconPath,
                    width: 20.w,
                    height: 20.w,
                    colorFilter: ColorFilter.mode(
                      iconStroke,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Text(
                label,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  color: _kText,
                ),
              ),
              const Spacer(),
              Text(
                total.toString(),
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w900,
                  color: _kText,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),

          // Stats row
          Container(
            padding: EdgeInsets.symmetric(vertical: 4.h),
            decoration: BoxDecoration(
              color: _kCardInner,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                _sub("Active", active, _kSuccess, () {
                  Get.to(() => CustomerListingV2Page(),
                      arguments: _listArgs("ACTIVE"));
                }),
                _sub("Lock", lock, _kLock, () {
                  Get.to(() => CustomerListingV2Page(),
                      arguments: _listArgs("LOCK"));
                }),
                _sub("Remove", remove, _kDanger, () {
                  Get.to(() => CustomerListingV2Page(),
                      arguments: _listArgs("REMOVE"));
                }),
                _sub("Pending", pending, _kWarning, () {
                  Get.to(() => CustomerListingV2Page(),
                      arguments: _listArgs("PENDING"));
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sub(String lbl, int val, Color col, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.r),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 4.h),
          child: Column(
            children: [
              Text(
                lbl,
                style: TextStyle(
                  fontSize: 10.5.sp,
                  color: _kTextSoft,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                val.toString(),
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w800,
                  color: col,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── 4 STAT CARDS ─────────────────────────────────────────────
class _DeviceKeyStatsRow extends StatelessWidget {
  final RetailerDashboardController c;
  const _DeviceKeyStatsRow({required this.c});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _StatCard(
                iconPath: "assets/icons/android2.svg",
                iconBg: _kIconBgGreen,
                label: "Key\nBalance",
                value: c.keyBalance.value.toString(),
                valueColor: _kValGreen,
                borderColor: _kSuccess.withOpacity(0.3),
                onTap: () => Get.to(KeyTransactionsPage()),
              ),
            ),
            SizedBox(width: 7.w),
            Expanded(
              child: _StatCard(
                iconPath: "assets/icons/android_new.svg",
                iconBg: _kIconBgOrange,
                label: "Used\nKey",
                value: (c.androidKeyTotal.value + c.runningKeyTotal.value)
                    .toString(),
                valueColor: _kValOrange,
                borderColor: _kLock.withOpacity(0.3),
                onTap: () => Get.to(
                  CustomerListingV2Page(title: "Used Keys"),
                  arguments: {
                    "type": "total",
                    "deviceType": "ALL",
                    "key_type": 0
                  },
                ),
              ),
            ),
            SizedBox(width: 7.w),
            Expanded(
              child: _StatCard(
                iconPath: "assets/icons/total_user.svg",
                iconBg: _kIconBgBlue,
                label: "Total\nDevices",
                value: c.totalUsers.value.toString(),
                valueColor: _kValBlue,
                borderColor: _kPrimary.withOpacity(0.3),
                onTap: () => Get.to(
                  CustomerListingV2Page(title: "Total Devices"),
                  arguments: {
                    "type": "active_pending",
                    "deviceType": "ALL",
                    "key_type": 0
                  },
                ),
              ),
            ),
            SizedBox(width: 7.w),
            Expanded(
              child: _StatCard(
                iconPath: "assets/icons/active_user.svg",
                iconBg: _kIconBgGreen,
                label: "Active\nDevices",
                value: c.activeUsers.value.toString(),
                valueColor: _kValCyan,
                borderColor: _kPrimary.withOpacity(0.3),
                onTap: () => Get.to(
                  CustomerListingV2Page(title: "Active Devices"),
                  arguments: {
                    "type": "active",
                    "deviceType": "ALL",
                    "key_type": 0
                  },
                ),
              ),
            ),
          ],
        ));
  }
}

class _StatCard extends StatelessWidget {
  final String iconPath;
  final Color iconBg;
  final String label;
  final String value;
  final Color valueColor;
  final Color borderColor;
  final VoidCallback onTap;

  const _StatCard({
    required this.iconPath,
    required this.iconBg,
    required this.label,
    required this.value,
    required this.valueColor,
    required this.borderColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: _kCard,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: borderColor, width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 28.w,
                  height: 28.w,
                  decoration: BoxDecoration(
                    color: iconBg,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      iconPath,
                      width: 16.w,
                      height: 16.w,
                      colorFilter: ColorFilter.mode(
                        valueColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_outward_rounded,
                  size: 12.sp,
                  color: valueColor.withOpacity(0.6),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w900,
                color: valueColor,
                height: 1,
              ),
            ),
            SizedBox(height: 3.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 9.5.sp,
                fontWeight: FontWeight.w600,
                color: _kTextSoft,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── BANNER CAROUSEL ──────────────────────────────────────────
class BannerCarousel extends StatelessWidget {
  const BannerCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<RetailerDashboardController>();

    return Column(
      children: [
        SizedBox(
          height: 190.h,
          child: Obx(() {
            final banners = c.bannerList;
            return PageView.builder(
              controller: c.pageController,
              itemCount: banners.isEmpty ? 1 : banners.length,
              onPageChanged: (i) => c.currentBanner.value = i,
              itemBuilder: (_, i) {
                final img =
                    banners.isEmpty ? "assets/images/logo.png" : banners[i];
                return _BannerCard(imagePath: img);
              },
            );
          }),
        ),
        SizedBox(height: 10.h),
        Obx(() {
          final total = c.bannerList.isEmpty ? 1 : c.bannerList.length;
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(total, (i) {
              final active = c.currentBanner.value == i;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                width: active ? 22.w : 7.w,
                height: 7.h,
                decoration: BoxDecoration(
                  color: active ? _kPrimary : _kBorderLight,
                  borderRadius: BorderRadius.circular(10.r),
                ),
              );
            }),
          );
        }),
      ],
    );
  }
}

class _BannerCard extends StatelessWidget {
  final String imagePath;
  const _BannerCard({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    final isNet = imagePath.startsWith("http");
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: isNet
            ? Image.network(
                imagePath,
                fit: BoxFit.cover,
                width: double.infinity,
                loadingBuilder: (_, child, prog) => prog == null
                    ? child
                    : Center(
                        child: CircularProgressIndicator(color: _kPrimary)),
                errorBuilder: (_, __, ___) =>
                    Image.asset("assets/images/logo.png", fit: BoxFit.cover),
              )
            : Image.asset(imagePath, fit: BoxFit.cover, width: double.infinity),
      ),
    );
  }
}

// ─── OPEN NEW KEY ─────────────────────────────────────────────
void openNewKey(NewKeyEntry entry, String title) {
  Get.to(
    () => NewKeyScreen(entry: entry, title: title),
    binding: BindingsBuilder(() {
      Get.put(NewKeyController(entry: entry), tag: entry.name);
    }),
  );
}