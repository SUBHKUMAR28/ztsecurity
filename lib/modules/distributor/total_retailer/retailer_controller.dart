import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ZTSecurity/modules/distributor/dashboard/distributor_dash_controller.dart';
import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_model.dart';
import 'package:ZTSecurity/app/services/distributor_retailers_service.dart';

import 'package:ZTSecurity/model/distributor_retailers_response.dart';

enum RetailerListType { total, active, today }

// }
class RetailerController extends GetxController {
  final RetailerListType listType;

  final String? vendorType;
  final String? status;
  final String? tag;


  RetailerController({
    this.listType = RetailerListType.total,
    this.vendorType,
    this.status,
    this.tag,
  });
  // RetailerController({this.listType = RetailerListType.total});

  RxList<RetailerModel> retailerList = <RetailerModel>[].obs;
  RxList<RetailerModel> filteredList = <RetailerModel>[].obs;

  final searchCtrl = TextEditingController();

  int page = 1;
  final int limit = 20;
  bool hasMore = true;

  final isLoading = false.obs;
  final isLoadingMore = false.obs; // ✅ restore

  final _service = DistributorRetailersService();

  /// ✅ keep old variables (no impact)
  RxBool isSaving = false.obs;
  final debitCtrl = TextEditingController();
  final creditCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();

  final DistributorDashController distributorController = Get.find();
  // final distributorId = "69bbbaefba37074637663271";

  String get distributorId => distributorController.userId.value;

  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    searchCtrl.addListener(_search);
    debugPrint("🆔 DISTRIBUTOR ID:INIT- $distributorId");

    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        fetchRetailers(loadMore: true);
      }
    });

    fetchRetailers();
  }

  
  Future<void> fetchRetailers({bool loadMore = false}) async {
    if (loadMore) {
      if (!hasMore || isLoadingMore.value) return;
      isLoadingMore.value = true;
      page++;
    } else {
      isLoading.value = true;
      page = 1;
      hasMore = true;
    }

    try {
      List<DistributorRetailerItem> list = [];

      /// 🔥 DISTRIBUTOR / SUB DISTRIBUTOR (NEW FLOW)
      if (listType == RetailerListType.total && vendorType != null) {
        debugPrint("🟢 VENDOR TYPE: $vendorType | STATUS: $status");

        list = await _service.getVendors(
          type: vendorType!, // distributor / sub_distributor
          status: status,    // active / deactive / null
          page: page,
          limit: limit,
        );
      }

      /// 🔥 NORMAL TOTAL RETAILERS
      else if (listType == RetailerListType.total) {
        debugPrint("🟡 NORMAL TOTAL RETAILERS");

        list = await _service.getAllRetailers(
          page: page,
          limit: limit,
        );
      }

      /// 🔥 ACTIVE RETAILERS
      else if (listType == RetailerListType.active) {
        debugPrint("🟢 ACTIVE RETAILERS");

        list = await _service.getActiveRetailersNew(
          page: page,
          limit: limit,
        );
      }

      /// 🔥 TODAY RETAILERS
      else if (listType == RetailerListType.today) {
        debugPrint("📅 TODAY RETAILERS");

        list = await _service.getAllTodayRetailers(
          page: page,
          limit: limit,
          todayOnly: true,
        );
      }

      debugPrint("📊 PAGE $page COUNT: ${list.length}");

      /// ✅ PAGINATION CHECK
      if (list.length < limit) {
        hasMore = false;
      }

      final mapped =
      list.map((e) => RetailerModel.fromApi(e)).toList();

      /// ✅ ADD / REPLACE DATA
      if (loadMore) {
        retailerList.addAll(mapped);
      } else {
        retailerList.assignAll(mapped);
      }

      debugPrint("📦 FINAL LIST COUNT: ${retailerList.length}");

      _search();
    } catch (e) {
      debugPrint("❌ PAGINATION ERROR: $e");
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }
  /// ✅ SEARCH (same as before)
  void _search() {
    final q = searchCtrl.text.trim().toLowerCase();

    if (q.isEmpty) {
      filteredList.assignAll(retailerList);
      return;
    }

    filteredList.assignAll(
      retailerList.where((r) =>
      r.name.toLowerCase().contains(q) ||
          r.id.toLowerCase().contains(q) ||
          r.mobile.contains(q) ||
          r.email.toLowerCase().contains(q) ||
          r.state.toLowerCase().contains(q)),
    );
  }

  /// ✅ RESTORED TOGGLE (IMPORTANT 🔥)
  // Future<void> toggleRetailerStatus(RetailerModel retailer, bool newValue) async {
  //   if (retailer.isToggling.value) return;
  //
  //   final oldValue = retailer.isActive.value;
  //
  //   retailer.isActive.value = newValue;
  //   retailer.isToggling.value = true;
  //
  //   try {
  //     final resp = await _service.toggleRetailerStatus(retailer.retailerId);
  //
  //     if (resp == null || resp.status != 200 || resp.data == null) {
  //       retailer.isActive.value = oldValue;
  //
  //       Get.snackbar("Error", "Failed to update status",
  //           snackPosition: SnackPosition.BOTTOM);
  //       return;
  //     }
  //
  //     retailer.isActive.value = resp.data!;
  //   } finally {
  //     retailer.isToggling.value = false;
  //   }
  // }

  Future<void> toggleRetailerStatus(RetailerModel retailer, bool newValue) async {
    if (retailer.isToggling.value) return;

    final oldValue = retailer.isActive.value;

    // ✅ Optimistic UI
    retailer.isActive.value = newValue;
    retailer.isToggling.value = true;

    try {
      debugPrint("🔄 TOGGLE → retailerId: ${retailer.retailerId}, newValue: $newValue");

      final resp = await _service.toggleRetailerStatus(
        retailer.retailerId,
        newValue,
      );

      debugPrint("🔄 TOGGLE RESP → success: ${resp?.success}, isActive: ${resp?.isActive}, msg: ${resp?.message}");

      if (resp == null || resp.success != true) {
        // ❌ revert UI on failure
        retailer.isActive.value = oldValue;

        final errMsg = (resp?.message.isNotEmpty == true)
            ? resp!.message
            : "Failed to update status";

        Get.snackbar("Error", errMsg,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: const Color(0xFFFFEBEE),
            colorText: const Color(0xFFC62828));
        return;
      }

      // ✅ FINAL VALUE FROM API
      retailer.isActive.value = resp.isActive;

      Get.snackbar(
        "Success",
        resp.message.isNotEmpty ? resp.message : "Status updated successfully",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFE8F5EC),
        colorText: const Color(0xFF2E7D32),
      );

      // ✅ Remove item from list if it no longer matches current filter
      // e.g. Active list → toggled to Inactive → remove from list
      if (status != null) {
        final shouldBeActive = status!.toLowerCase() == "active";
        final isNowActive = resp.isActive;

        if (shouldBeActive != isNowActive) {
          // Item no longer belongs in this filtered list → remove it
          retailerList.remove(retailer);
          filteredList.remove(retailer);
          debugPrint("✅ Item removed from list (status mismatch after toggle)");
        }
      }


    } finally {
      retailer.isToggling.value = false;
    }
  }
  @override
  void onClose() {
    searchCtrl.dispose();
    scrollController.dispose(); // 🔥 ADD THIS

    super.onClose();
  }
}