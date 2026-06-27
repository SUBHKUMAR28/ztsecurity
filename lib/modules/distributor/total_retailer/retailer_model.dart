import 'package:ZTSecurity/model/distributor_retailers_response.dart';
import 'package:get/get.dart';



import 'package:ZTSecurity/model/distributor_retailers_response.dart';
import 'package:get/get.dart';

class RetailerModel {
  final String retailerId;
  final String id;
  final String customId;
  final String name;
  final String? image;
  final String mobile;
  final String email;
  final String state;
  final String createdAt;
  final double balance;

  final KeyBalance keyBalance;

  /// ✅ reactive fields
  final RxBool isActive;
  final RxBool isToggling = false.obs;

  RetailerModel({
    required this.retailerId,
    required this.id,
    required this.customId,
    required this.name,
    required this.image,
    required this.mobile,
    required this.email,
    required this.state,
    required this.createdAt,
    required this.balance,
    required this.keyBalance,
    required bool active,
  }) : isActive = active.obs;

  /// ✅ FIXED FACTORY 🔥
  factory RetailerModel.fromApi(DistributorRetailerItem e) {
    final kb = e.keyBalance; // 👈 assume already parsed

    return RetailerModel(
      retailerId: e.retailerId,
      customId: e.customId,
      id: e.retailerCode,
      name: e.retailerName,
      image: e.image,
      mobile: e.mobile,
      email: e.email,
      state: e.state,
      createdAt: e.createdAt,

      /// 🔥 MAIN FIX
      keyBalance: kb,

      /// 🔥 BALANCE FROM total_available
      balance: (kb.totalAvailable).toDouble(),

      active: e.status,
    );
  }
}