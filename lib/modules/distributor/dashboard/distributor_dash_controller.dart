import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ZTSecurity/app/services/distributor_dashboard_service.dart';
import 'package:ZTSecurity/app/services/profile_api_services.dart';
import 'package:ZTSecurity/model/dashboard_response.dart';


class DistributorDashController extends GetxController {

  ///Sub Distributor
  final totalSubDistributor = 0.obs;
  final activeSubDistributor = 0.obs;
  final inActiveSubDistributor = 0.obs;

  ///Distributors
  final totalDistributor = 0.obs;
  final activeDistributor = 0.obs;
  final inActiveDistributor = 0.obs;

  final name = ''.obs;
  final email = ''.obs;
  final profileImage = 'assets/images/profile.png'.obs;
  final userId = ''.obs;
  final isLoading = false.obs;
  final isDashboardLoading = false.obs;

  // ✅ STATS
  final keyBalance = 0.obs;
  final usedKey = 0.obs;
  final totalRetailers = 0.obs;
  final activeRetailers = 0.obs;
  final inActiveRetailers = 0.obs;

  final totalSubRetailers = 0.obs;
  final activeSubRetailers = 0.obs;
  final inActiveSubRetailers = 0.obs;

  final activeActivations = 0.obs;
  final todaysRetailers = 0.obs;

  // ✅ BANNERS (dynamic like retailer)
  final bannerList = <String>[].obs;
  RxInt currentBanner = 0.obs;
  PageController pageController = PageController();

  final _profileService = ProfileService();
  final _dashService = DistributorDashboardService();

  // ---------------- AUTO SLIDE ----------------
  Timer? _timer;

  void autoSlide() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!pageController.hasClients || bannerList.length <= 1) return;

      int next = (currentBanner.value + 1) % bannerList.length;

      pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    });
  }


  // ---------------- PROFILE ----------------
  Future<void> fetchProfile() async {
    isLoading.value = true;

    final resp = await _profileService.getProfile();

    isLoading.value = false;

    if (resp?.status != 200 || resp?.data?.user == null) {
      debugPrint("❌ PROFILE FAILED");
      return;
    }

    final user = resp!.data!.user!;

    name.value = user.displayName;
    userId.value = user.id ?? '';

    email.value = user.email ?? '';


    debugPrint("🆔 USER ID SAVED (PROFILE): ${userId.value}");

    debugPrint("✅ PROFILE LOADED");

  }
  DashAppUpdate? appUpdateData;

  // ---------------- DASHBOARD ----------------
  Future<void> fetchDashboard() async {
    isDashboardLoading.value = true;

    final resp = await _dashService.getDistributorDashboard();

    isDashboardLoading.value = false;

    if (resp == null || resp.success != true || resp.data == null) {
      debugPrint("❌ DASH FAILED: ${resp?.message}");
      return;
    }

    final d = resp.data!;

    // ✅ USER INFO
    fetchProfile();
    name.value = d.user?.name ?? name.value;
    email.value = d.user?.email ?? email.value;
    profileImage.value = d.user?.profileImage ?? '';
    userId.value = d.user?.id ?? userId.value;
    userType.value = d.user?.type ?? "";

    print("🔥 USER TYPE: ${userType.value}");

    /// ✅ DISTRIBUTOR → vendorStats
    final vendorSummary = d.vendorStats?.summary;
    final sub = d.vendorStats?.byType?.subDistributor;
    final dist = d.vendorStats?.byType?.distributor;

    final vendor = d.vendorStats?.byType?.vendor;
    final subRetailer = d.vendorStats?.byType?.retailer;


    ///retailer-vendor
    // ✅ FIX: total = active + inactive (API total includes deleted users → inflated count)
    activeRetailers.value = vendor?.active ?? 0;
    inActiveRetailers.value = vendor?.inactive ?? 0;
    totalRetailers.value = activeRetailers.value + inActiveRetailers.value;

    ///sub retailer -retailer
    activeSubRetailers.value = subRetailer?.active ?? 0;
    inActiveSubRetailers.value = subRetailer?.inactive ?? 0;
    totalSubRetailers.value = activeSubRetailers.value + inActiveSubRetailers.value;

    /// set subdistributor count
    activeSubDistributor.value = sub?.active ?? 0;
    inActiveSubDistributor.value = sub?.inactive ?? 0;
    totalSubDistributor.value = activeSubDistributor.value + inActiveSubDistributor.value;

    /// set distributor count
    activeDistributor.value = dist?.active ?? 0;
    inActiveDistributor.value = dist?.inactive ?? 0;
    totalDistributor.value = activeDistributor.value + inActiveDistributor.value;
    update();

    // // ✅ BANNERS (same logic as retailer)
    // bannerList.value = (d.banners ?? [])
    //     .where((b) => b["isActive"] == true)
    //     .map<String>((b) => b["imageUrl"] ?? "")
    //     .where((url) => url.isNotEmpty)
    //     .toList();

    bannerList.value = (d.banners ?? [])
        .where((b) => b["isActive"] == true)
        .map<String>((b) => b["imageUrl"] ?? "")
        .where((url) => url.isNotEmpty)
        .toList();

    debugPrint("🟢 BANNERS: ${bannerList.length}");

    // ✅ STATS MAPPING (IMPORTANT)
    keyBalance.value = d.keys?.totalBalance ?? 0;   // totalBalance
    usedKey.value = d.keys?.totalUsed ?? 0;         // totalUsed

    // totalRetailers.value = d.customers?.total ?? 0; // total
    // activeRetailers.value = d.customers?.active ?? 0; // active


    // ✅ OTHER STATS (same)
    keyBalance.value = d.keys?.totalBalance ?? 0;
    usedKey.value = d.keys?.totalUsed ?? 0;

    activeActivations.value = d.customers?.linked ?? 0;
    todaysRetailers.value = d.customers?.newToday ?? 0;
    checkAppUpdate(d.appUpdate);
    appUpdateData = d.appUpdate;
    update();

    debugPrint("✅ DASH LOADED");
    debugPrint("KeyBalance: ${keyBalance.value}");
    debugPrint("UsedKey: ${usedKey.value}");
    debugPrint("TotalRetailers: ${totalRetailers.value}");
    debugPrint("ActiveRetailers: ${activeRetailers.value}");
  }

  // ---------------- REFRESH ----------------
  Future<void> refreshAll() async {
    await Future.wait([
      fetchDashboard(),
      fetchProfile()
    ]);
  }

  Future<void> checkAppUpdate(DashAppUpdate? update) async {
    if (update == null) return;

    try {
      final packageInfo = await PackageInfo.fromPlatform();

      final currentVersion = packageInfo.version; // 1.0.0
      final currentBuild = int.tryParse(packageInfo.buildNumber) ?? 0;

      final serverVersion = update.versionName ?? "0.0.0";
      final serverBuild = int.tryParse(update.versionCode ?? "0") ?? 0;

      debugPrint("📱 CURRENT: $currentVersion ($currentBuild)");
      debugPrint("🌐 SERVER: $serverVersion ($serverBuild)");

      /// ✅ Compare build number first (recommended)
      if (serverBuild > currentBuild) {
        _showUpdateDialog(update);
      }
    } catch (e) {
      debugPrint("❌ Update check failed: $e");
    }
  }

  void _showUpdateDialog(DashAppUpdate update) {
    Get.dialog(
      WillPopScope(
        onWillPop: () async => !(update.forceUpdate ?? false),
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Color(0xFFEEF2FF), Colors.white],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.system_update, size: 50, color: Colors.blue),

                const SizedBox(height: 10),

                const Text(
                  "Update Available 🚀",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "Version ${update.versionName}",
                  style: const TextStyle(fontSize: 14),
                ),

                const SizedBox(height: 10),

                Text(
                  update.changelog ?? "",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 13),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    /// ❌ Skip button (only if NOT force update)
                    if (!(update.forceUpdate ?? false))
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Get.back(),
                          child: const Text("Later"),
                        ),
                      ),

                    if (!(update.forceUpdate ?? false))
                      const SizedBox(width: 10),

                    
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          final urlString = update.downloadUrl ?? "";

                          if (urlString.isEmpty) {
                            Get.snackbar("Error", "Invalid download URL");
                            return;
                          }

                          final Uri uri = Uri.parse(urlString);

                          final success = await launchUrl(
                            uri,
                            mode: LaunchMode.externalApplication, // force browser
                          );

                          if (!success) {
                            Get.snackbar("Error", "Unable to open update link");
                          }
                        },
                        child: const Text("Update Now"),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: !(update.forceUpdate ?? false),
    );
  }

  final userType = ''.obs; // 🔥 NEW
  // ---------------- INIT ----------------
  @override
  void onInit() {
    super.onInit();
    refreshAll();
    autoSlide();
  }

  @override
  void onClose() {
    _timer?.cancel();
    pageController.dispose();
    super.onClose();
  }
}