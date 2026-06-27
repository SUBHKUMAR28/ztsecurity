// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'notification_controller.dart';

// class NotificationPage extends StatelessWidget {
//   NotificationPage({super.key});

//   final NotificationController ctrl =
//   Get.put(NotificationController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           _header(),
//           Expanded(
//             child: Obx(
//                   () => ListView.builder(
//                 padding:
//                 const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//                 itemCount: ctrl.notifications.length,
//                 itemBuilder: (context, index) {
//                   final item = ctrl.notifications[index];
//                   return _notificationCard(item);
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ---------------- Header ----------------
//   Widget _header() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.fromLTRB(16, 50, 16, 24),
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             Color(0xffDDE7FF),
//             Color(0xffF5F7FF),
//           ],
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//         ),
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(28),
//           bottomRight: Radius.circular(28),
//         ),
//       ),
//       child: Row(
//         children: [
//           GestureDetector(
//             onTap: () => Get.back(),
//             child: Container(
//               padding: const EdgeInsets.all(10),
//               decoration: const BoxDecoration(
//                 color: Color(0xffEEF3FF),
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(
//                 Icons.arrow_back,
//                 size: 16,
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           const Text(
//             "Notification",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w600,
//               color: Colors.black87,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ---------------- Notification Card ----------------
//   Widget _notificationCard(NotificationModel item) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 14),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.03),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Icon
//           Container(
//             height: 46,
//             width: 46,
//             decoration: BoxDecoration(
//               color: item.iconBgColor,
//               shape: BoxShape.circle,
//             ),
//             child: Center(
//               child: SvgPicture.asset(
//                 item.icon,
//                 height: 22,
//                 width: 22,
//               ),
//             ),
//           ),
//           const SizedBox(width: 14),

//           // Content
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         item.title,
//                         style: const TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                     Text(
//                       item.time,
//                       style: const TextStyle(
//                         fontSize: 13,
//                         color: Color(0xff3B5AF6),
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   item.message,
//                   style: const TextStyle(
//                     fontSize: 13,
//                     color: Colors.black54,
//                     height: 1.4,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'notification_controller.dart';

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

class NotificationPage extends StatelessWidget {
  NotificationPage({super.key});

  final NotificationController ctrl = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,                          // ✅ orange bg
      body: Column(
        children: [
          _header(),
          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                itemCount: ctrl.notifications.length,
                itemBuilder: (context, index) {
                  final item = ctrl.notifications[index];
                  return _notificationCard(item);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Header ──────────────────────────────────────────────────────────────
  Widget _header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_kPrimary, _kPrimaryL],            // ✅ orange gradient
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.22), // ✅ white tint
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                size: 16,
                color: Colors.white,                   // ✅ white icon
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Text(
            "Notification",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.white,                     // ✅ white title
            ),
          ),
        ],
      ),
    );
  }

  // ── Notification Card ────────────────────────────────────────────────────
  Widget _notificationCard(NotificationModel item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _kCard,                                 // ✅ white card
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kBorder, width: 1), // ✅ orange border
        boxShadow: [
          BoxShadow(
            color: _kPrimary.withOpacity(0.06),        // ✅ orange shadow
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Icon ──────────────────────────────────────
          Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: item.iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: SvgPicture.asset(
                item.icon,
                height: 22,
                width: 22,
              ),
            ),
          ),
          const SizedBox(width: 14),

          // ── Content ───────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: _kNavy,               // ✅ navy title
                        ),
                      ),
                    ),
                    Text(
                      item.time,
                      style: const TextStyle(
                        fontSize: 12,
                        color: _kPrimary,              // ✅ orange time
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  item.message,
                  style: const TextStyle(
                    fontSize: 13,
                    color: _kTextGrey,                 // ✅ grey message
                    height: 1.4,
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
