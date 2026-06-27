
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:ZTSecurity/app/constants/app_colors.dart';
import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_controller.dart';
import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_model.dart';
import 'package:ZTSecurity/modules/distributor/total_retailer/view_retailer_page.dart';
import 'package:flutter_svg/flutter_svg.dart';

// ─── COLORS ───────────────────────────────────────────────────
const _kOrange      = Color(0xFFE85D04);
const _kOrangeLight = Color(0xFFFF7A2F);
const _kBg          = Color(0xFFFFF5EE);
const _kCard        = Colors.white;
const _kNavy        = Color(0xFF0B2A76);

class RetailerCard extends StatelessWidget {
  final RetailerModel retailer;
  final RetailerController controller;

  const RetailerCard({
    super.key,
    required this.retailer,
    required this.controller,
  });

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return "-";
    final parsed = DateTime.tryParse(date);
    if (parsed == null) return "-";
    const months = [
      "January","February","March","April","May","June",
      "July","August","September","October","November","December"
    ];
    return "${parsed.day} ${months[parsed.month - 1]} ${parsed.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kOrange.withOpacity(0.2), width: 1),
        boxShadow: [
          BoxShadow(
            color: _kOrange.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        children: [
          // ── TOP ──
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "ID: ${retailer.customId}",
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: _kNavy,
                ),
              ),
              Obx(() {
                final active = retailer.isActive.value;
                return Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: active
                        ? const Color(0xFFE8F5EC)
                        : const Color(0xFFFFEBEE),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: active
                          ? const Color(0xFF2E7D32)
                          : const Color(0xFFC62828),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    active ? "Active" : "Inactive",
                    style: TextStyle(
                      color: active
                          ? const Color(0xFF2E7D32)
                          : const Color(0xFFC62828),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              }),
            ],
          ),

          Divider(height: 24, color: _kOrange.withOpacity(0.2)),

          // ── DETAILS — no image box ──
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _row(Icons.person_outline,         "Retailer Name:", retailer.name),
              _row(Icons.phone_outlined,          "Mobile:",        retailer.mobile),
              _row(Icons.email_outlined,          "Email:",         retailer.email),
              _row(Icons.location_on_outlined,    "State:",         retailer.state),
              _row(Icons.calendar_today_outlined, "Created:",       formatDate(retailer.createdAt)),
            ],
          ),
          Divider(height: 24, color: _kOrange.withOpacity(0.2)),

          // ── BOTTOM ──
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(Icons.account_balance_wallet_outlined,
                        color: _kOrange, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      "Balance: ₹${retailer.keyBalance.totalAvailable.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: _kNavy,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Switch ──
              Obx(() {
                final toggling = retailer.isToggling.value;
                return IgnorePointer(
                  ignoring: toggling,
                  child: Opacity(
                    opacity: toggling ? 0.6 : 1,
                    child: Switch(
                      value: retailer.isActive.value,
                      onChanged: (v) =>
                          controller.toggleRetailerStatus(retailer, v),
                      activeColor: Colors.white,
                      activeTrackColor: _kOrange,
                      inactiveThumbColor: Colors.grey.shade400,
                      inactiveTrackColor: Colors.grey.shade200,
                    ),
                  ),
                );
              }),

              // ── View Button ──
              ElevatedButton(
                onPressed: () => Get.to(() => ViewRetailerPage(
                      retailerId: retailer.customId,
                      retailer: retailer,
                      controllerTag: controller.tag,
                    )),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _kOrange,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24)),
                ),
                child: const Text("View",
                    style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _openFullImage(String imageUrl) {
    Get.dialog(
      Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Center(
              child: InteractiveViewer(
                child: Image.network(imageUrl),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close,
                      color: Colors.white, size: 24),
                ),
              ),
            ),
          ],
        ),
      ),
      barrierColor: Colors.black,
    );
  }

  // ── Row with icon ──
  Widget _row(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 15, color: _kOrange),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 13, color: Colors.black),
                children: [
                  TextSpan(
                    text: "$label ",
                    style: const TextStyle(color: Colors.black54),
                  ),
                  TextSpan(
                    text: value,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: _kNavy,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}