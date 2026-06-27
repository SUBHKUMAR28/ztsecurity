import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:ZTSecurity/app/constants/map_open_halper.dart';
import 'package:ZTSecurity/app/utils/date_formate.dart';
import 'package:ZTSecurity/model/device_command_model.dart';
import 'package:ZTSecurity/modules/customer_listing/customer_details/customer_detail_v2_controller.dart';
import 'package:ZTSecurity/modules/retailer/Add_new_key/new_key_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// ── Theme ──────────────────────────────────────────────────────────────────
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

class CustomerDetailV2Page extends StatelessWidget {
  CustomerDetailV2Page({super.key});

  final CustomerDetailV2Controller ctrl =
      Get.find<CustomerDetailV2Controller>();
  final NewKeyController c = Get.find<NewKeyController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _tabs(),
          Expanded(
            child: Obx(() {
              switch (ctrl.selectedTab.value) {
                case 1:
                  return _commandsTab(context);
                case 2:
                  return _emiTab(context);
                default:
                  return customerTab();
              }
            }),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: const SizedBox.shrink(),
    );
  }

  // ── AppBar ──────────────────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: _kPrimary,
      elevation: 0,
      leading: GestureDetector(
        onTap: () => Get.back(),
        child: Container(
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.22),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 28),
        ),
      ),
      title: const Text(
        "Customer Details",
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16),
      ),
      centerTitle: true,
    );
  }

  // ── Tabs ─────────────────────────────────────────────────────────────────
  Widget _tabs() {
    final labels = ['Customer', 'Commands']; // EMI removed
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_kPrimary, _kPrimaryL],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      padding:  EdgeInsets.fromLTRB( 16.w,4.h,16.w,14.h,),
      child: Obx(
        () => Row(
          children: List.generate(labels.length, (i) {
            final active = ctrl.selectedTab.value == i;
            return Expanded(
              child: GestureDetector(
                onTap: () => ctrl.selectedTab.value = i,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 214),
                  margin: EdgeInsets.only(right: i < 2 ? 8 : 0),
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  decoration: BoxDecoration(
                    color: active ? Colors.white : Colors.white.withOpacity(0.28),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Center(
                    child: Text(
                      labels[i],
                      style: TextStyle(
                        color: active ? _kPrimary : Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  //  CUSTOMER TAB
  // ═══════════════════════════════════════════════════════════════════════════

  Widget customerTab() {
    return Obx(() {
      if (ctrl.isDetailsLoading.value) {
        return const Center(child: CircularProgressIndicator(color: _kPrimary));
      }
      if (ctrl.customer.value == null) {
        return Center(
          child: TextButton(
            onPressed: ctrl.fetchCustomerDetails,
            child: const Text("Retry", style: TextStyle(color: _kPrimary)),
          ),
        );
      }
      return SingleChildScrollView(
        padding:  EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
        child: Column(
          children: [
            _profileCard(),
            const SizedBox(height: 14),
            _deviceInfoCard(),
            const SizedBox(height: 14),
            _documentsCard(),
          ],
        ),
      );
    });
  }

  // ── Customer: Profile Card ──────────────────────────────────────────────
  Widget _profileCard() {
    final imageUrl = (ctrl.productImage ?? '').trim();
    final hasImage = imageUrl.isNotEmpty;

    return _card(
      child: Row(
        children: [
          GestureDetector(
            onTap: hasImage ? () => _showFullImage(imageUrl) : null,
            child: Hero(
              tag: imageUrl.isEmpty ? 'avatar' : imageUrl,
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: _kBorder, width: 2.5),
                  color: const Color(0xFFFFF0E6),
                ),
                child: ClipOval(
                  child: hasImage
                      ? Image.network(imageUrl, fit: BoxFit.cover)
                      : const Icon(Icons.person, size: 30, color: _kPrimary),
                ),
              ),
            ),
          ),
           SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ctrl.customerName,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w800, color: _kNavy)),
                 SizedBox(height: 4.h),
                Text(ctrl.customerPhone,
                    style: const TextStyle(fontSize: 12, color: _kTextGrey)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Customer: Device Info Card ──────────────────────────────────────────
  Widget _deviceInfoCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Device Info"),
          const SizedBox(height: 12),
          _modernTile(icon: Icons.sim_card_outlined,      label: "SIM 1",        value: ctrl.customerPhone),
          _modernTile(icon: Icons.qr_code_outlined,       label: "IMEI 1",       value: ctrl.imei1),
          _modernTile(icon: Icons.qr_code_2_outlined,     label: "IMEI 2",       value: ctrl.imei2),
          _modernTile(icon: Icons.phone_android_outlined, label: "Brand / Model", value: ctrl.brandModel, isLast: true),
        ],
      ),
    );
  }

  Widget _modernTile({
    required IconData icon,
    required String label,
    required String value,
    bool isLast = false,
  }) {
    return Column(
      children: [
        Padding(
          padding:  EdgeInsets.symmetric(vertical: 8.h),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF0E6),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: _kPrimary, size: 14),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label,
                        style: const TextStyle(fontSize: 11, color: _kTextGrey)),
                    const SizedBox(height: 2),
                    Text(value,
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1A1A))),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!isLast) const Divider(color: _kBorder, height: 1),
      ],
    );
  }

  // ── Customer: Documents Card ────────────────────────────────────────────
  Widget _documentsCard() {
    final aadhaarFront = ctrl.customer.value?.aadhaarFront ?? "";
    final aadhaarBack  = ctrl.customer.value?.aadhaarBack  ?? "";
    final signature    = ctrl.customer.value?.signature    ?? "";

    final docs = [
      {"title": "Aadhaar Front", "url": aadhaarFront, "icon": Icons.credit_card_outlined},
      {"title": "Aadhaar Back",  "url": aadhaarBack,  "icon": Icons.credit_card_outlined},
      {"title": "Signature",     "url": signature,    "icon": Icons.draw_outlined},
      {"title": "Agreement",     "url": "local",      "icon": Icons.picture_as_pdf_outlined, "isDownload": true},
    ];

    final visible = docs
        .where((d) =>
            d["isDownload"] == true ||
            (d["url"] as String).trim().isNotEmpty)
        .toList();

    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Documents"),
          const SizedBox(height: 14),
          if (visible.isEmpty)
            const Text("No documents available",
                style: TextStyle(color: _kTextGrey, fontSize: 13))
          else
            Column(
              children: visible
                  .map((doc) => Padding(
                        padding:  EdgeInsets.only(bottom: 8.h),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            final url = doc["url"] as String;
                            if (url == "local") {
                              ctrl.generateAgreementFromCustomerDetail();
                            } else {
                              ctrl.viewDoc(url);
                            }
                          },
                          child: Container(
                            width: double.infinity,
                            padding:  EdgeInsets.symmetric(
                                horizontal: 14.w, vertical: 12.h),
                            decoration: BoxDecoration(
                              border: Border.all(color: _kBorder, width: 1),
                              borderRadius: BorderRadius.circular(12),
                              color: const Color(0xFFFFF0E6),
                            ),
                            child: Row(
                              children: [
                                Icon(doc["icon"] as IconData,
                                    size: 20, color: _kPrimary),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    doc["title"] as String,
                                    style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: _kNavy),
                                  ),
                                ),
                                Text(
                                  doc["isDownload"] == true ? "Download" : "View",
                                  style: const TextStyle(
                                      fontSize: 11, color: _kPrimary),
                                ),
                                const SizedBox(width: 6),
                                Icon(
                                  doc["isDownload"] == true
                                      ? Icons.download_outlined
                                      : Icons.visibility_outlined,
                                  size: 18,
                                  color: _kPrimary,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ))
                  .toList(),
            ),
        ],
      ),
    );
  }

  // ── Customer: Full Image Viewer ─────────────────────────────────────────
  void _showFullImage(String imageUrl) {
    Get.dialog(
      Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Center(
              child: Hero(
                tag: imageUrl,
                child: InteractiveViewer(
                  minScale: 0.8,
                  maxScale: 4,
                  child: Image.network(imageUrl, fit: BoxFit.contain),
                ),
              ),
            ),
            Positioned(
              top: MediaQuery.of(Get.context!).padding.top + 10,
              right: 16,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 22),
                ),
              ),
            ),
          ],
        ),
      ),
      barrierColor: Colors.black.withOpacity(0.95),
      transitionDuration: const Duration(milliseconds: 300),
      transitionCurve: Curves.easeInOut,
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  //  COMMANDS TAB
  // ═══════════════════════════════════════════════════════════════════════════
 final uiCommands = [
  "Mobile No",
  "Location",
  "Offline Lock",
  "Offline Unlock",
  "Active Restriction",
];
  Widget _commandsTab(BuildContext context) {
  // return SingleChildScrollView(
  //   //  physics: const NeverScrollableScrollPhysics(),
  //      physics: const ClampingScrollPhysics(),
  return SizedBox(
  height: MediaQuery.of(context).size.height * 0.90,
  child: SingleChildScrollView(
    physics: const NeverScrollableScrollPhysics(),
    //  NeverScrollable hatao — scroll hone do
    padding:  EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0.h),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 0),

        // ── Device Status Card ──────────────────────────────
        _deviceStatusCard(),
        const SizedBox(height:3),

        // ── Command Grid ────────────────────────────────────
        // GridView.builder(
        //   shrinkWrap: true,
        //   physics: const NeverScrollableScrollPhysics(),
        //   itemCount: ctrl.orderedCommands.length,
        //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        //     crossAxisCount: 3,
        //     childAspectRatio: 0.82,
        //     crossAxisSpacing: 10,
        //     mainAxisSpacing: 10,
        //   ),
        //   itemBuilder: (_, i) {
        //     final title = ctrl.orderedCommands[i];
        //     if (ctrl.specialCommands.contains(title)) {
        //       return _actionCommandCard(
        //         title: title,
        //         iconPath: ctrl.iconFor(title),
        //         onTap: () => onSpecialCommandTap(title),
        //       );
        //     }
        //     final internalKey =
        //         ctrl.displayToInternalCommand[title] ?? title;
        //     return Obx(() {
        //       final command = ctrl.commands[internalKey];
        //       final isComingSoon =
        //           ctrl.comingSoonCommands.contains(title);
        //       return _toggleCommandCard(
        //         title: title,
        //         iconPath: ctrl.iconFor(internalKey),
        //         value: command?.value ?? false,
        //         loading: ctrl.isCommandLoading(internalKey),
        //         onChanged: isComingSoon
        //             ? (_) {}
        //             : (v) async {
        //                 if (internalKey == "Lock Device" ||
        //                     internalKey == "ACTIVE_RESTRICTION") {
        //                   final confirm = await Get.dialog<bool>(
        //                     _confirmDialog(
        //                       icon: internalKey == "Lock Device"
        //                           ? (v ? Icons.lock : Icons.lock_open)
        //                           : Icons.security,
        //                       title: "Confirmation",
        //                       message: internalKey == "Lock Device"
        //                           ? (v
        //                               ? "Are you sure you want to lock this device?"
        //                               : "Are you sure you want to unlock this device?")
        //                           : (v
        //                               ? "Enable active restriction?"
        //                               : "Disable active restriction?"),
        //                       confirmLabel: internalKey == "Lock Device"
        //                           ? (v ? "Lock" : "Unlock")
        //                           : (v ? "Enable" : "Disable"),
        //                     ),
        //                   );
        //                   if (confirm != true) return;
        //                 }
        //                 ctrl.onCommandToggle(internalKey, v);
        //               },
        //         isDisabled: isComingSoon,
        //       );
        //     });
        //   },
        // ),
       
        ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        // itemCount: ctrl.orderedCommands.length,
        itemCount: uiCommands.length,
        itemBuilder: (_, i) {
          // final title = ctrl.orderedCommands[i];
          final title = uiCommands[i];
          final isSpecial = ctrl.specialCommands.contains(title);
          final internalKey =
              ctrl.displayToInternalCommand[title] ?? title;

          return Obx(() {
            final command = ctrl.commands[internalKey];
            final isComingSoon = ctrl.comingSoonCommands.contains(title);
            final loading = ctrl.isCommandLoading(internalKey);

            return Container(
              margin: const EdgeInsets.only(bottom:  5),
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: _kCard,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _kBorder, width: 1),
                boxShadow: [
                  BoxShadow(
                    color: _kPrimary.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // ── Icon ──────────────────────────────────────
                  Container(
                    width: 38,
                    height: 38,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: title == "Location"
                          ? _kPrimary
                          : _kPrimary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: SvgPicture.asset(
                      ctrl.iconFor(isSpecial ? title : internalKey),
                      fit: BoxFit.contain,
                      colorFilter: ColorFilter.mode(
                          title == "Location" ? Colors.white : _kPrimary,
                          BlendMode.srcIn),
                      placeholderBuilder: (_) => Icon(
                          Icons.widgets,
                          color: title == "Location"
                              ? Colors.white
                              : const Color.fromARGB(162, 255, 111, 0),
                          size: 18),
                          
                    ),
                  ),
                  const SizedBox(width: 14),

                  // ── Title ─────────────────────────────────────
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: _kNavy,
                ),
              ),
            ),

            // ── Action ────────────────────────────────────
            if (isComingSoon)
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _kRed.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text("Soon",
                    style: TextStyle(
                        fontSize: 10,
                        color: _kRed,
                        fontWeight: FontWeight.w700)),
              )
            else if (loading)
              const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                    strokeWidth: 2, color: _kPrimary),
              )
            else if (isSpecial)
   GestureDetector(
    onTap: () => onSpecialCommandTap(title),
    child: Container(
      padding: EdgeInsets.symmetric(
          horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: _kPrimary,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Text(
            "Open",
            style: TextStyle(
              fontSize: 11,
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(width: 4),
          Icon(
            Icons.arrow_forward_ios,
            size: 12,
            color: Colors.white,
          ),
        ],
      ),
    ),
   )
            else
              Transform.scale(
                scale: 0.85,
                child: Switch(
                  value: command?.value ?? false,
                  onChanged: (v) async {
                    if (internalKey == "Lock Device" ||
                        internalKey == "ACTIVE_RESTRICTION") {
                      final confirm = await Get.dialog<bool>(
                        _confirmDialog(
                          icon: internalKey == "Lock Device"
                              ? (v ? Icons.lock : Icons.lock_open)
                              : Icons.security,
                          title: "Confirmation",
                          message: internalKey == "Lock Device"
                              ? (v
                                  ? "Are you sure you want to lock this device?"
                                  : "Are you sure you want to unlock this device?")
                              : (v
                                  ? "Enable active restriction?"
                                  : "Disable active restriction?"),
                          confirmLabel: internalKey == "Lock Device"
                              ? (v ? "Lock" : "Unlock")
                              : (v ? "Enable" : "Disable"),
                        ),
                      );
                      if (confirm != true) return;
                    }
                    ctrl.onCommandToggle(internalKey, v);
                  },
                  activeTrackColor: _kPrimary,
                  activeColor: Colors.white,
                ),
              ),
          ],
        ),
      );
    });
   },
   ),
        const SizedBox(height: 1),

        // ── Social Media Card ────────────────────────────────
        Obx(() {
          final loading = ctrl.isCommandLoading("Social Media");
          return _socialMediaCard(
            value: ctrl.commands["Social Media"]!.value,
            isLoading: loading,
            onChanged: loading
                ? null
                : (v) => ctrl.onCommandToggle("Social Media", v),
          );
        }),
        const SizedBox(height: 8),

        // ── Remove Device ────────────────────────────────────
        Obx(() {
          final loading = ctrl.isCommandLoading("Remove Key");
          return GestureDetector(
            onTap: loading
                ? null
                : () => Get.dialog(_removeDeviceDialog()),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 16.h),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 111, 0),
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: loading
                  ? const SizedBox(
                      height: 14,
                      width: 14,
                      child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2))
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.delete_outline,
                            color: Colors.white, size: 14),
                        SizedBox(width: 8),
                        Text("Remove Device",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w800)),
                      ],
                    ),
            ),
          );
        }),

        const SizedBox(height: 10),
      ],
    ),
   ),
    );
  
}

  // ── Commands: Device Status Card ────────────────────────────────────────
  Widget _deviceStatusCard() {
    return Obx(() {
      final status = ctrl.deviceStatus;

      final Color statusColor = status == "ACTIVE"
          ? _kGreen
          : status == "REMOVED"
              ? Colors.orange
              : Colors.blue;

      final IconData statusIcon = status == "ACTIVE"
          ? Icons.check_circle_outline
          : status == "REMOVED"
              ? Icons.remove_circle_outline
              : Icons.hourglass_empty_outlined;

      final String statusLabel = status == "ACTIVE"
          ? "● Active"
          : status == "REMOVED"
              ? "● Removed"
              : "● Pending";

      return Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: _kCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _kBorder, width: 1),
          boxShadow: [
            BoxShadow(
              color: _kPrimary.withOpacity(0.07),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status row
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(statusIcon, color: statusColor, size: 15),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text("Device Status",
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: _kNavy)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: statusColor, width: 1),
                  ),
                  child: Text(statusLabel,
                      style: TextStyle(
                          color: statusColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w700)),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Divider(color: _kBorder, height: 1),
            const SizedBox(height: 14),

            // Lock / Unlock buttons
            // Lock / Unlock buttons
Row(
  children: [
    Expanded(
      child: Obx(() {
        final isSelected = !ctrl.isDeviceLocked; // ✅ unlock selected when device unlocked
        return OutlinedButton.icon(
          onPressed: ctrl.isUnlocking.value ? null : ctrl.unlockNow,
          icon: ctrl.isUnlocking.value
              ? const SizedBox(
                  height: 16, width: 16,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: _kGreen))
              : Icon(Icons.lock_open_outlined,
                  color: isSelected ? Colors.white : _kGreen, size: 18),
          label: Text(
            ctrl.isUnlocking.value ? "Unlocking..." : "Unlock",
            style: TextStyle(
                color: isSelected ? Colors.white : _kGreen,
                fontWeight: FontWeight.w800,
                fontSize: 13),
          ),
          style: OutlinedButton.styleFrom(
            backgroundColor: isSelected
                ? _kGreen                        // ✅ filled when selected
                : const Color(0xFFF1FBF4),       // outline when not selected
            side: const BorderSide(color: _kGreen, width: 1.2),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(35)),
            padding:  EdgeInsets.symmetric(vertical: 13.h),
          ),
        );
      }),
    ),
    const SizedBox(width: 12),
    Expanded(
      child: Obx(() {
        final isSelected = ctrl.isDeviceLocked; // ✅ lock selected when device locked
        final isActiveSelected = ctrl.isActiveRestriction;
        return ElevatedButton.icon(
          onPressed: ctrl.isLocking.value ? null : ctrl.lockNow,
          icon: ctrl.isLocking.value
              ? const SizedBox(
                  height: 16, width: 16,
                  child: CircularProgressIndicator(
                      color: Colors.white, strokeWidth: 2))
              : Icon(Icons.lock_outlined,
                  color: isSelected ? Colors.white : _kRed, size: 18),
          label: Text(
            ctrl.isLocking.value ? "Locking..." : "Lock",
            style: TextStyle(
                color: isSelected ? Colors.white : _kRed,
                fontWeight: FontWeight.w800,
                fontSize: 13),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: isSelected
                ? _kRed                          // ✅ filled when selected
                : Colors.transparent,            // transparent when not selected
            elevation: 0,
            side: BorderSide(color: _kRed, width: 1.2), // ✅ border always
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(35)),
            padding:  EdgeInsets.symmetric(vertical: 13.h),
          ),
        );
      }),
    ),
  ],
),
          ],
        ),
      );
    });
  }

  // ── Commands: Toggle Command Card ───────────────────────────────────────
  Widget _toggleCommandCard({
    required String title,
    required String iconPath,
    required bool value,
    required bool loading,
    required ValueChanged<bool> onChanged,
    required bool isDisabled,
  }) {
    return Opacity(
      opacity: isDisabled ? 0.5 : 1,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: _kCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _kBorder, width: 1),
          boxShadow: [
            BoxShadow(
                color: _kPrimary.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 3))
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SvgPicture.asset(iconPath,
                height: 30,
                width: 30,
                placeholderBuilder: (_) =>
                    const Icon(Icons.widgets, color: _kPrimary, size: 22)),
            Expanded(
              child: Center(
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 10, fontWeight: FontWeight.w700, color: _kNavy),
                ),
              ),
            ),
            if (isDisabled)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: _kRed.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text("Coming Soon",
                    style: TextStyle(
                        fontSize: 8, color: _kRed, fontWeight: FontWeight.w700)),
              )
            else if (loading)
              const SizedBox(
                  height: 16, width: 16,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: _kPrimary))
            else
              Transform.scale(
                scale: 0.72,
                child: Switch(
                  value: value,
                  onChanged: isDisabled ? null : onChanged,
                  activeTrackColor: _kPrimary,
                  activeColor: Colors.white,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ── Commands: Action Command Card ───────────────────────────────────────
  Widget _actionCommandCard({
    required String title,
    required String iconPath,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          decoration: BoxDecoration(
            color: _kCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _kBorder, width: 1),
            boxShadow: [
              BoxShadow(
                  color: _kPrimary.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 3))
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFFFF0E6),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.06), blurRadius: 6)
                    ],
                  ),
                  padding: const EdgeInsets.all(10),
                  child: SvgPicture.asset(iconPath, fit: BoxFit.contain),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: Center(
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: _kNavy),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    
  }

  // ── Commands: Social Media Card ─────────────────────────────────────────
  Widget _socialMediaCard({
    required bool value,
    required bool isLoading,
    required ValueChanged<bool>? onChanged,
  }) {
    Widget iconBubble(String asset) {
      return Container(
        width: 42, height: 35,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: _kBorder, width: 1),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6)
          ],
        ),
        padding: const EdgeInsets.all(8),
        child: SvgPicture.asset(asset,
            errorBuilder: (_, __, ___) =>
                const Icon(Icons.apps, size: 16, color: _kPrimary)),
      );
    }

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kBorder, width: 1),
        boxShadow: [
          BoxShadow(
              color: _kPrimary.withOpacity(0.07),
              blurRadius: 12,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF0E6),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.public_outlined, color: _kPrimary, size: 14),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text("Social Media",
                    style: TextStyle(
                        fontWeight: FontWeight.w800, fontSize: 14, color: _kNavy)),
              ),
              isLoading
                  ? const SizedBox(
                      height: 28, width: 28,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: _kPrimary))
                  : Transform.scale(
                      scale: 0.85,
                      child: Switch(
                        value: value,
                        onChanged: onChanged,
                        activeTrackColor: _kPrimary,
                        activeColor: Colors.white,
                      ),
                    ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              iconBubble("assets/icons/commands/youtube_colour.svg"),
              iconBubble("assets/icons/commands/whatsupp_colour.svg"),
              iconBubble("assets/icons/commands/facebook_color.svg"),
              iconBubble("assets/icons/commands/insta_colour.svg"),
            ],
          ),
        ],
      ),
    );
  }

  // ── Commands: Remove Device Dialog ──────────────────────────────────────
  Widget _removeDeviceDialog() {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: _kRed.withOpacity(0.1), shape: BoxShape.circle),
              child: const Icon(Icons.delete_outline, color: _kRed, size: 30),
            ),
            const SizedBox(height: 16),
            const Text("Remove Device?",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text(
              "This will permanently remove the device from the system.",
              textAlign: TextAlign.center,
              style: TextStyle(color: _kTextGrey, fontSize: 13, height: 1.5),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    style: OutlinedButton.styleFrom(
                        padding:  EdgeInsets.symmetric(vertical: 13.h),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14))),
                    child: const Text("Cancel",
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Get.back();
                      onSpecialCommandTap("Remove Key");
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: _kRed,
                        padding:  EdgeInsets.symmetric(vertical: 13.h),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14))),
                    child: const Text("Remove",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w800)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── Commands: Special Command Handler ───────────────────────────────────
  Future<void> onSpecialCommandTap(String title) async {
    if (title == 'Location') { showLocationPopup(); return; }
    if (title == 'Mobile No') {
      if (ctrl.actualDeviceId.isEmpty) {
        Get.snackbar("Error", "Device ID missing"); return;
      }
      if (Get.isDialogOpen ?? false) Get.back();
      showMobileNumberPopup(simNumbers: [], isLoading: true);
      List<String> numbers = [];
      try { numbers = await ctrl.fetchSimNumbers(); } catch (e) { debugPrint("❌ $e"); }
      if (Get.isDialogOpen ?? false) Get.back();
      showMobileNumberPopup(simNumbers: numbers, isLoading: false);
      return;
    }
    if (title == 'Offline Lock') {
      ctrl.handleOfflineCommand(true);
      showOfflineNumberDialog(isLock: true);
      return;
    }
    if (title == 'Offline Unlock') {
      ctrl.handleOfflineCommand(false);
      showOfflineNumberDialog(isLock: false);
      return;
    }
    if (title == 'Remove Key') { await ctrl.sendRemoveKeyCommand(); return; }
  }

  // ── Commands: Confirm Dialog ────────────────────────────────────────────
  Widget _confirmDialog({
    required IconData icon,
    required String title,
    required String message,
    required String confirmLabel,
  }) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _kPrimary.withOpacity(0.1)),
              child: Icon(icon, color: _kPrimary, size: 35),
            ),
            const SizedBox(height: 14),
            Text(title,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text(message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 13, color: _kTextGrey, height: 1.5)),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(result: false),
                    style: OutlinedButton.styleFrom(
                      padding:  EdgeInsets.symmetric(vertical: 13.h),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: const Text("Cancel",
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Get.back(result: true),
                    style: ElevatedButton.styleFrom(
                      padding:  EdgeInsets.symmetric(vertical: 13.h),
                      backgroundColor: _kPrimary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Text(confirmLabel,
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w800)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── Commands: Scheduler Dialog ──────────────────────────────────────────
  void showSchedulerDialog() {
    DateTime? selectedDate;
    TimeOfDay? selectedTime;
    bool isLoading = false;
    Get.dialog(Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: StatefulBuilder(builder: (context, setState) {
        return Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24), color: _kCard),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  shape: BoxShape.circle, color: _kPrimary.withOpacity(.1)),
              child: const Icon(Icons.lock_clock, color: _kPrimary, size: 35),
            ),
            const SizedBox(height: 12),
            const Text("Schedule Lock",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            const Text("Select date & time to lock device",
                style: TextStyle(color: _kTextGrey, fontSize: 12)),
            const SizedBox(height: 14),
            InkWell(
              onTap: () async {
                final picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2100));
                if (picked != null) setState(() => selectedDate = picked);
              },
              child: _pickerBox(
                  icon: Icons.calendar_today,
                  text: selectedDate == null
                      ? "Select Date"
                      : DateFormat("dd MMM yyyy").format(selectedDate!)),
            ),
            const SizedBox(height: 10),
            InkWell(
              onTap: () async {
                final picked = await showTimePicker(
                    context: context, initialTime: TimeOfDay.now());
                if (picked != null) setState(() => selectedTime = picked);
              },
              child: _pickerBox(
                  icon: Icons.access_time,
                  text: selectedTime == null
                      ? "Select Time"
                      : selectedTime!.format(context)),
            ),
            const SizedBox(height: 22),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: isLoading ? null : () => Get.back(),
                  style: OutlinedButton.styleFrom(
                      padding:  EdgeInsets.symmetric(vertical: 13.h),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14))),
                  child: const Text("Cancel",
                      style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () async {
                          if (selectedDate == null || selectedTime == null) {
                            Get.snackbar("Error", "Select date & time");
                            return;
                          }
                          setState(() => isLoading = true);
                          final dt = DateTime(
                              selectedDate!.year, selectedDate!.month,
                              selectedDate!.day, selectedTime!.hour,
                              selectedTime!.minute);
                          final formatted =
                              DateFormat("yyyy-MM-ddTHH:mm:ss").format(dt);
                          await ctrl.scheduleLockApi(formatted);
                          setState(() => isLoading = false);
                        },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: _kPrimary,
                      elevation: 0,
                      padding:  EdgeInsets.symmetric(vertical: 13.h),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14))),
                  child: isLoading
                      ? const SizedBox(
                          height: 16, width: 16,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2))
                      : const Text("Schedule",
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.w800)),
                ),
              ),
            ]),
          ]),
        );
      }),
    ));
  }

  // ── Commands: Offline Number Dialog ────────────────────────────────────
 void showOfflineNumberDialog({required bool isLock}) {
  final ctrl = Get.find<CustomerDetailV2Controller>();
  TextEditingController numberCtrl = TextEditingController();
  List<String> simNumbers = [];
  bool isLoading = true;
  bool isSending = false;
  bool isFetched = false;

  Get.dialog(Dialog(
    insetPadding: const EdgeInsets.symmetric(horizontal: 14),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    child: StatefulBuilder(builder: (context, setState) {
      if (isLoading && !isFetched) {
        isFetched = true;
        ctrl.fetchSimNumbers().then((list) {
          simNumbers = list;
          isLoading = false;
          if (simNumbers.isNotEmpty) numberCtrl.text = simNumbers.first;
          setState(() {});
        });
      }

      return Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: _kCard),           // ✅ white
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _kPrimary.withOpacity(.1)),   // ✅ orange tint
            child: Icon(isLock ? Icons.lock : Icons.lock_open,
                color: _kPrimary, size: 35),          // ✅ orange
          ),
          const SizedBox(height: 14),
          Text(isLock ? "Offline Lock" : "Offline Unlock",
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: _kNavy)),                    // ✅ navy
          const SizedBox(height: 28),

          if (isLoading)
            CircularProgressIndicator(color: _kPrimary)  // ✅ orange
          else if (simNumbers.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: _kBorder),   // ✅ orange border
                  color: const Color(0xFFFFF3E0)),        // ✅ warm bg
              child: Row(children: [
                Icon(Icons.phone, color: _kPrimary),     // ✅ orange
                const SizedBox(width: 10),
                Expanded(
                    child: Text(numberCtrl.text,
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: _kNavy))),            // ✅ navy
              ]),
            )
          else
            // ✅ Number nahi mila — blank readonly box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _kBorder, width: 1),  // ✅ orange border
                color: const Color(0xFFFFF3E0),                  // ✅ warm bg
              ),
              child: Row(children: [
                Icon(Icons.phone_disabled_outlined,
                    color: _kTextGrey, size: 20),        // ✅ grey
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    "",   // ✅ blank
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ]),
            ),

          const SizedBox(height: 14),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: (isSending || simNumbers.isEmpty)
                  ? null
                  : () async {
                      final number = numberCtrl.text.trim();
                      if (number.isEmpty || number.length < 10) {
                        Get.snackbar("Error", "Enter valid number");
                        return;
                      }
                      final confirm = await Get.dialog<bool>(
                        _confirmDialog(
                          icon: isLock ? Icons.lock : Icons.lock_open,
                          title: "Confirmation",
                          message: isLock
                              ? "Send offline lock to $number?"
                              : "Send offline unlock to $number?",
                          confirmLabel: "Yes",
                        ),
                      );
                      if (confirm != true) return;
                      setState(() => isSending = true);
                      await ctrl.sendOfflineCommandApi(
                          number: number, isLock: isLock);
                      if (Get.isDialogOpen == true) {
                        Navigator.of(Get.overlayContext!).pop();
                      }
                      Get.closeAllSnackbars();
                      Get.rawSnackbar(
                        message: isLock
                            ? "Offline Lock sent"
                            : "Offline Unlock sent",
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: _kGreen,        // ✅ green
                      );
                      setState(() => isSending = false);
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: _kPrimary,              // ✅ orange
                disabledBackgroundColor:
                    _kPrimary.withOpacity(0.3),          // ✅ faded orange
                elevation: 0,
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: isSending
                  ? const SizedBox(
                      height: 28,
                      width: 28,
                      child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2))
                  : Text(
                      simNumbers.isEmpty
                          ? "Number Not Available"
                          : "Send Command",
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800)),
            ),
          ),
        ]),
      );
    }),
  ));
}
  // ── Commands: Mobile Number Popup ───────────────────────────────────────
  void showMobileNumberPopup(
      {required List<String> simNumbers, bool isLoading = false}) {
    Get.dialog(
      Dialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            if (isLoading) ...[
              const SizedBox(height: 10),
              const CircularProgressIndicator(color: _kPrimary),
              const SizedBox(height: 14),
              const Text("Fetching SIM numbers...",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: _kTextGrey)),
            ] else ...[
              if (simNumbers.isEmpty) ...[
                const Icon(Icons.sim_card_alert_outlined,
                    size: 40, color: _kTextGrey),
                const SizedBox(height: 8),
                _simInfoRow("SIM Number", "Not available"),
              ] else
                ...simNumbers.asMap().entries.map((e) => Padding(
                      padding: EdgeInsets.only(bottom: 8.h),
                      child: _simInfoRow("SIM ${e.key + 1}", e.value),
                    )),
            ],
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (Get.isDialogOpen ?? false) Get.back();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _kPrimary,
                  elevation: 0,
                  padding:  EdgeInsets.symmetric(vertical: 13.h),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text("Dismiss",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w800)),
              ),
            ),
          ]),
        ),
      ),
      barrierDismissible: false,
    );
  }

  Widget _simInfoRow(String label, String value) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kBorder, width: 1.2),
        color: const Color(0xFFFFF3E0),
      ),
      child: Row(children: [
        Expanded(
          child: Text("$label  :",
              style: const TextStyle(
                  fontSize: 13, color: _kTextGrey, fontWeight: FontWeight.w500)),
        ),
        Text(value,
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w800, color: _kNavy)),
      ]),
    );
  }

  // ── Commands: Location Popup ────────────────────────────────────────────
  Future<void> showLocationPopup() async {
    await ctrl.getLocationCommand();
    await ctrl.fetchDeviceLocation();
    ctrl.startAutoLocationRefresh(intervalMinutes: 5);
    Get.dialog(Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 14),
      child: Obx(() => Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(35),
              color: _kCard,
              border: Border.all(color: _kBorder),
            ),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                InkWell(
                  onTap: () {
                    ctrl.stopAutoLocationRefresh();
                    Get.back();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        color: const Color(0xFFFFF0E6),
                        borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.close, color: const Color(0xFFFFFFFF), size: 28),
                  ),
                ),
                const Expanded(
                  child: Text("Device Location",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w800, color: _kNavy)),
                ),
                const SizedBox(width: 36),
              ]),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color(0xFFFFF3E0),
                  border: Border.all(color: _kBorder),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(ctrl.lastUpdatedText.value,
                      style: const TextStyle(color: _kTextGrey, fontSize: 11)),
                  const SizedBox(height: 8),
                  Row(children: [
                    const Icon(Icons.location_on, color: _kPrimary, size: 38),
                    const SizedBox(width: 6),
                    Expanded(
                        child: Text(ctrl.deviceAddress.value,
                            style: const TextStyle(fontSize: 13))),
                  ]),
                  const SizedBox(height: 8),
                  Row(children: [
                    Container(
                        width: 8, height: 8,
                        decoration: const BoxDecoration(
                            color: Colors.green, shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    const Text("Live Tracking ON",
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Colors.green)),
                  ]),
                  if (ctrl.isLocationLoading.value)
                    const Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Center(
                            child: CircularProgressIndicator(color: _kPrimary))),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.map_outlined, size: 32),
                      label: const Text("View on Map"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _kPrimary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(35)),
                      ),
                      onPressed: () =>
                          openMap(ctrl.latitude.value, ctrl.longitude.value),
                    ),
                  ),
                ]),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => ctrl.fetchDeviceLocation(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kPrimary,
                    elevation: 0,
                    padding:  EdgeInsets.symmetric(vertical: 13.h),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(35)),
                  ),
                  child: const Text("Refresh Location",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w800)),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    ctrl.stopAutoLocationRefresh();
                    Get.back();
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: _kPrimary),
                    padding:  EdgeInsets.symmetric(vertical: 13.h),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(35)),
                  ),
                  child: const Text("Cancel",
                      style: TextStyle(
                          color: _kPrimary, fontWeight: FontWeight.w800)),
                ),
              ),
            ]),
          )),
    ));
  }

  // ── Commands: App Update Dialog ─────────────────────────────────────────
  void showAppUpdateDialog() {
    final ctrl = Get.find<CustomerDetailV2Controller>();
    Get.dialog(Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24), color: _kCard),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                shape: BoxShape.circle, color: _kPrimary.withOpacity(.1)),
            child: const Icon(Icons.system_update_outlined,
                color: _kPrimary, size: 35),
          ),
          const SizedBox(height: 14),
          const Text("Update App",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          const Text(
            "Are you sure you want to update the app on this device?",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: _kTextGrey, height: 1.5),
          ),
          const SizedBox(height: 22),
          Row(children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Get.back(),
                style: OutlinedButton.styleFrom(
                    padding:  EdgeInsets.symmetric(vertical: 13.h),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14))),
                child: const Text("Cancel",
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: () async {
                  final deviceId = ctrl.actualDeviceId;
                  if (deviceId.isEmpty) {
                    Get.back();
                    Get.snackbar("Error", "Device ID missing");
                    return;
                  }
                  try {
                    final req = DeviceCommandRequest(
                        deviceId: deviceId, commandType: "UPDATE_APP");
                    await ctrl.sendUpdateAppCommand(req);
                    if (Get.isDialogOpen == true) {
                      Navigator.of(Get.overlayContext!).pop();
                    }
                    Get.closeAllSnackbars();
                    Get.rawSnackbar(
                        message: "App update command sent",
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.green,
                        margin: const EdgeInsets.all(12),
                        borderRadius: 12,
                        duration: const Duration(seconds: 2));
                  } catch (e) {
                    Get.back();
                    Get.snackbar("Error", "Failed to send command");
                  }
                },
                style: ElevatedButton.styleFrom(
                    padding:  EdgeInsets.symmetric(vertical: 13.h),
                    backgroundColor: _kPrimary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14))),
                child: const Text("Update",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w800)),
              ),
            ),
          ]),
        ]),
      ),
    ));
  }

  // ── Commands: Picker Box ────────────────────────────────────────────────
  Widget _pickerBox({required IconData icon, required String text}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kBorder),
      ),
      child: Row(children: [
        Icon(icon, size: 28, color: _kPrimary),
        const SizedBox(width: 10),
        Text(text, style: const TextStyle(fontSize: 13)),
      ]),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  //  EMI TAB
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _emiTab(BuildContext context) {
    if (ctrl.isDetailsLoading.value) {
      return const Center(child: CircularProgressIndicator(color: _kPrimary));
    }
    if (ctrl.customer.value == null) {
      return Center(
        child: TextButton(
          onPressed: ctrl.fetchCustomerDetails,
          child: const Text("Retry", style: TextStyle(color: _kPrimary)),
        ),
      );
    }
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
      child: _emiTableCard(context),
    );
  }

  // ── EMI: Table Card ─────────────────────────────────────────────────────
  Widget _emiTableCard(BuildContext context) {
    return _card(
      child: Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _emiTableHeader(),
            const Divider(color: _kBorder),
            ...List.generate(ctrl.emis.length, (i) {
              final e      = ctrl.emis[i];
              final isPaid = e.status == CustomerDetailV2EmiStatus.paid;
              return _emiTableRow(
                  context, i, e.date, e.amount, e.status.label, isPaid);
            }),
          ],
        ),
      ),
    );
  }

  // ── EMI: Table Header ───────────────────────────────────────────────────
  Widget _emiTableHeader() {
    const style = TextStyle(
        fontSize: 11, fontWeight: FontWeight.w800, color: _kNavy);
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Row(
        children: const [
          Expanded(flex: 3, child: Text("Date",   style: style)),
          Expanded(flex: 2, child: Text("Amount", style: style)),
          Expanded(flex: 2, child: Text("Status", style: style)),
          Expanded(flex: 2, child: Text("Action", style: style)),
        ],
      ),
    );
  }

  // ── EMI: Table Row ──────────────────────────────────────────────────────
  Widget _emiTableRow(BuildContext context, int index, String date,
      String amount, String status, bool isPaid) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(date,
                    style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A1A))),
              ),
              Expanded(
                flex: 2,
                child: Text(amount,
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1A1A))),
              ),
              Expanded(
                flex: 2,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: isPaid
                        ? Colors.green.withOpacity(0.10)
                        : Colors.red.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    status,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: isPaid ? _kGreen : _kRed,
                        fontSize: 10,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: GestureDetector(
                  onTap: () => _showEmiActionSheet(context, index),
                  child: Container(
                    padding:  EdgeInsets.symmetric(vertical: 6.h, horizontal: 4.w),
                    decoration: BoxDecoration(
                      color: _kPrimary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: const Text("Update",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w800)),
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(color: _kBorder, height: 1),
      ],
    );
  }

  // ── EMI: Action Bottom Sheet ────────────────────────────────────────────
  void _showEmiActionSheet(BuildContext context, int index) {
    final e = ctrl.emis[index];
    CustomerDetailV2EmiStatus selectedStatus = e.status;
    DateTime selectedDate = DateTime.tryParse(e.date) ?? DateTime.now();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return StatefulBuilder(
          builder: (ctx, setState) {
            return Container(
              padding: EdgeInsets.only(
                left: 20, right: 20, top: 24,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Handle bar
                  Center(
                    child: Container(
                      width: 40, height: 4,
                      decoration: BoxDecoration(
                          color: _kBorder,
                          borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                  const SizedBox(height: 18),

                  const Text("Update EMI Status",
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w800, color: _kNavy)),
                  const SizedBox(height: 4),
                  Text("EMI Date: ${e.date}  •  Amount: ${e.amount}",
                      style: const TextStyle(fontSize: 12, color: _kTextGrey)),
                  const SizedBox(height: 20),

                  const Text("Select Status",
                      style: TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w700, color: _kNavy)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      // Paid chip
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() =>
                              selectedStatus = CustomerDetailV2EmiStatus.paid),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding:  EdgeInsets.symmetric(vertical: 14.h ),
                            decoration: BoxDecoration(
                              color: selectedStatus == CustomerDetailV2EmiStatus.paid
                                  ? _kGreen
                                  : Colors.green.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                  color: _kGreen,
                                  width: selectedStatus ==
                                          CustomerDetailV2EmiStatus.paid
                                      ? 0
                                      : 1),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.check_circle_outline,
                                    color: selectedStatus ==
                                            CustomerDetailV2EmiStatus.paid
                                        ? Colors.white
                                        : _kGreen,
                                    size: 18),
                                const SizedBox(width: 6),
                                Text("Paid",
                                    style: TextStyle(
                                        color: selectedStatus ==
                                                CustomerDetailV2EmiStatus.paid
                                            ? Colors.white
                                            : _kGreen,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 14)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Unpaid chip
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() =>
                              selectedStatus = CustomerDetailV2EmiStatus.unpaid),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding:  EdgeInsets.symmetric(vertical: 14.h ),
                            decoration: BoxDecoration(
                              color: selectedStatus ==
                                      CustomerDetailV2EmiStatus.unpaid
                                  ? _kRed
                                  : Colors.red.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                  color: _kRed,
                                  width: selectedStatus ==
                                          CustomerDetailV2EmiStatus.unpaid
                                      ? 0
                                      : 1),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.cancel_outlined,
                                    color: selectedStatus ==
                                            CustomerDetailV2EmiStatus.unpaid
                                        ? Colors.white
                                        : _kRed,
                                    size: 18),
                                const SizedBox(width: 6),
                                Text("Unpaid",
                                    style: TextStyle(
                                        color: selectedStatus ==
                                                CustomerDetailV2EmiStatus.unpaid
                                            ? Colors.white
                                            : _kRed,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 14)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  const Text("Payment Date",
                      style: TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w700, color: _kNavy)),
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: ctx,
                        initialDate: selectedDate,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                        builder: (context, child) => Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: const ColorScheme.light(
                              primary: _kPrimary,
                              onPrimary: Colors.white,
                              onSurface: _kNavy,
                            ),
                          ),
                          child: child!,
                        ),
                      );
                      if (picked != null) setState(() => selectedDate = picked);
                    },
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 14.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF3E0),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: _kBorder),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today,
                              color: _kPrimary, size: 20),
                          const SizedBox(width: 10),
                          Text(
                            "${selectedDate.day.toString().padLeft(2, '0')} / "
                            "${selectedDate.month.toString().padLeft(2, '0')} / "
                            "${selectedDate.year}",
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: _kNavy),
                          ),
                          const Spacer(),
                          const Icon(Icons.edit_calendar_outlined,
                              color: _kTextGrey, size: 18),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Update button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        final emi = ctrl.emis[index];
                        emi.status = selectedStatus;
                        emi.date = "${selectedDate.year}-"
                            "${selectedDate.month.toString().padLeft(2, '0')}-"
                            "${selectedDate.day.toString().padLeft(2, '0')}";
                        ctrl.emis.refresh();
                        Navigator.of(ctx).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _kPrimary,
                        elevation: 0,
                        padding: EdgeInsets.symmetric(vertical: 15.h),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      child: const Text("Update Status",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w800)),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  //  SHARED HELPERS
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kBorder, width: 0.8),
        boxShadow: [
          BoxShadow(
            color: _kPrimary.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _sectionTitle(String text) {
    return Row(
      children: [
        Container(
          width: 4.w, height: 28,
          decoration: BoxDecoration(
              color: _kPrimary, borderRadius: BorderRadius.circular(4)),
        ),
        const SizedBox(width: 8),
        Text(text,
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w800, color: _kNavy)),
      ],
    );
  }

  String fmtMoney(num v)        => "₹ ${v.toStringAsFixed(2)}";
  String fmtDate(String v)      => (v.trim().isEmpty || v == "-") ? "-" : formatApiDate(v);
  String fmtTenureMonths(int m) => m > 0 ? "$m Months" : "-";
  String fmtPercent(double p) {
    final val = (p <= 1) ? (p * 100) : p;
    return "${val.round()}%";
  }
}
