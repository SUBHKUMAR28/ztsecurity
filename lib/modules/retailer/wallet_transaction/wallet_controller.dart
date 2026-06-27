import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum KeyType { android, iphone }

class WalletTransactionController extends GetxController {
  // ---------------- SCROLL ----------------
  final scrollController = ScrollController();

  // ---------------- STATES ----------------
  var isLoading = false.obs;
  var isLoadingMore = false.obs;

  var selectedKey = KeyType.android.obs;
  var filterType = "all".obs;

  // ---------------- SUMMARY ----------------
  var totalKey = 0.obs;
  var usedKey = 0.obs;
  var balanceKey = 0.obs;

  // ---------------- DATA LIST ----------------
  var transactions = <TransactionModel>[].obs;

  // ---------------- PAGINATION ----------------
  int page = 1;
  bool hasMore = true;

  @override
  void onInit() {
    super.onInit();

    fetchFirstPage();

    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        fetchMore();
      }
    });
  }

  // ---------------- FIRST LOAD ----------------
  Future<void> fetchFirstPage() async {
    page = 1;
    hasMore = true;
    transactions.clear();

    isLoading.value = true;

    try {
      await _fetchApi();
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------- LOAD MORE ----------------
  Future<void> fetchMore() async {
    if (isLoadingMore.value || !hasMore) return;

    isLoadingMore.value = true;
    page++;

    try {
      await _fetchApi();
    } finally {
      isLoadingMore.value = false;
    }
  }

  // ---------------- API CALL (DUMMY) ----------------
  Future<void> _fetchApi() async {
    await Future.delayed(const Duration(milliseconds: 800));

    // 🔥 DEMO DATA (replace with API)
    List<TransactionModel> newData = List.generate(10, (i) {
      return TransactionModel(
        title: "Transaction",
        name: "User $i",
        date: "2026-05-02",
        time: "10:30 AM",
        amount: "₹${100 + i}",
        isCredit: i % 2 == 0,
      );
    });

    transactions.addAll(newData);

    // fake pagination stop
    if (page == 3) {
      hasMore = false;
    }

    updateSummary();
  }

  // ---------------- FILTER ----------------
  List<TransactionModel> get filteredTransactions {
    if (filterType.value == "used") {
      return transactions.where((e) => e.isCredit == false).toList();
    }
    return transactions;
  }

  // ---------------- SUMMARY CALC ----------------
  void updateSummary() {
    totalKey.value = transactions.length;
    usedKey.value = transactions.where((e) => e.isCredit == false).length;
    balanceKey.value = transactions.where((e) => e.isCredit == true).length;
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}

// ---------------- MODEL ----------------
class TransactionModel {
  final String title;
  final String name;
  final String date;
  final String time;
  final String amount;
  final bool isCredit;

  TransactionModel({
    required this.title,
    required this.name,
    required this.date,
    required this.time,
    required this.amount,
    required this.isCredit,
  });
}