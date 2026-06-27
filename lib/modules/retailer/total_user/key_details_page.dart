import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:ZTSecurity/modules/customer_listing/customer_listing_v2_page.dart';
// import 'package:ZTSecurity/modules/retailer/total_user/user_listing_page.dart';
import 'key_details_controller.dart';

class KeyDetailsPage extends StatelessWidget {
  KeyDetailsPage({super.key});

  final KeyDetailsController ctrl = Get.put(KeyDetailsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F8FF), // 👈 light premium bg

      body: Column(
        children: [
          _header(),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ctrl.refreshData(),

              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(), // 🔥 MUST
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Obx(() {
                  if (ctrl.isLoading.value) {
                    return _loadingUi(); // ✅ loader widget
                  }

                  return Column(
                    children: [
                      const SizedBox(height: 16),
                      Obx(() => _singleTile(
                        icon: "assets/icons/double_key.svg",
                        title: "Total Key",
                        value: ctrl.totalKey.value.toString(),
                      )),

                      const SizedBox(height: 12),

                      // ✅ New Key dynamic
                      Obx(() => _keySection(
                        title: "Android Key",
                        value: ctrl.newKey.value,
                        stats: ctrl.newKeyStats,
                      )),

                      // ✅ Running Key dynamic
                      Obx(() => _keySection(
                        title: "Running Key",
                        value: ctrl.runningKey.value,
                        stats: ctrl.runningKeyStats,
                      )),

                      // ✅ iPhone Available dynamic
                      Obx(() => _keySection(
                        title: "iPhone Available",
                        value: ctrl.iphoneAvailable.value,
                        stats: ctrl.iphoneStats,
                        apple: true,
                      )),

                      const SizedBox(height: 12),

                      // ✅ bottom tiles dynamic
                      Obx(() => _bottomTiles()),

                      const SizedBox(height:50),
                    ],
                  );
                }),
              ),
            ),
          ),

        ],
      ),
    );
  }

  Widget _loadingUi() {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
  Widget _header() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 26),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xff6A8DFF),
            Color(0xff9FAEFF),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back, size: 16, color: Colors.white),
            ),
          ),
          const Spacer(),
          const Text(
            "Key Details",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
  Widget _singleTile({
    required String icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _box(),
      child: Row(
        children: [
          _icon(icon, const Color(0xffE3EAFF)),
          const SizedBox(width: 12),

          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xff3D5AFE),
            ),
          ),

          const Spacer(),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xffEEF2FF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _statCard(
      String title,
      int value,
      Color bg,
      String icon,
      VoidCallback? onTap,
      ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),

      child: Container(
        padding: const EdgeInsets.all(8),
        
        margin: const EdgeInsets.symmetric(horizontal: 6),
        // padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xffD9E0F5)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [

            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: bg.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: SvgPicture.asset(icon, height: 16),
                ),

                const SizedBox(width: 6),

                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7.0),
              child: Row(
                children: [
                  Text(
                    value.toString(),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xff1A237E),
                    ),
                  ),

                  const Spacer(),

                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.05),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_outward, size: 14),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _bottomTiles() {
    return Row(
      children: [
        Expanded(
          child: _bottomTile(
            "Loan Zone Key",
            ctrl.loanZoneKey.value.toString(),
            "assets/icons/bank.svg",
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _bottomTile(
            "E-Mandate",
            ctrl.eMandate.value.toString(),
            "assets/icons/e_mand.svg",
          ),
        ),
      ],
    );
  }

  

  Widget _keySection({
    required String title,
    required int value,
    required Map stats,
    bool apple = false,
  }) {
    final active = (stats["active"] ?? 0) as int;
    final lock = (stats["lock"] ?? 0) as int;
    final remove = (stats["remove"] ?? 0) as int;
    final pending = (stats["pending"] ?? 0) as int; // ✅ NEW

    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(14),
      decoration: _box(),
      child: Column(
        children: [
          
          Row(
            children: [
              _icon(
                apple ? "assets/icons/apple.svg" : "assets/icons/person_key.svg",
                apple ? const Color(0xffFFE5E8) : const Color(0xffE3EAFF),
              ),
              const SizedBox(width: 10),

              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff1A237E),
                ),
              ),

              const Spacer(),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xff6A8DFF), Color(0xff9FAEFF)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  value.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          /// ✅ 4 cards responsive grid
          GridView.count(
            padding: EdgeInsets.zero,
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.8,
            children: [

              _statCard(
                "Active",
                active,
                const Color(0xffE6F6EC),
                "assets/icons/active_user_key.svg",
                    () => Get.to(
                  CustomerListingV2Page(),
                  arguments: _listArgs(sectionTitle: title, statusType: "ACTIVE"),
                ),
              ),

              _statCard(
                "Lock",
                lock,
                const Color(0xffFFF4E5),
                "assets/icons/lock_user.svg",
                    () => Get.to(
                  CustomerListingV2Page(),
                  arguments: _listArgs(sectionTitle: title, statusType: "LOCK"),
                ),
              ),

              _statCard(
                "Remove",
                remove,
                const Color(0xffFDECEC),
                "assets/icons/remove_user.svg",
                    () => Get.to(
                  CustomerListingV2Page(),
                  arguments: _listArgs(sectionTitle: title, statusType: "REMOVE"),
                ),
              ),

              _statCard(
                "Pending",
                pending,
                const Color(0xffEEF3FF),
                "assets/icons/upcoming.svg", // ✅ add icon
                    () => Get.to(
                  CustomerListingV2Page(),
                  arguments: _listArgs(sectionTitle: title, statusType: "PENDING"),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _bottomTile(String title, String value, String icon) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: _box(),
      child: Row(
        children: [
          _icon(icon, const Color(0xffEEF3FF)),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff2C4ACF),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }



  BoxDecoration _box() => BoxDecoration(
    borderRadius: BorderRadius.circular(20),
    gradient: const LinearGradient(
      colors: [
        Colors.white,
        Color(0xffF3F6FF),
      ],
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 15,
        offset: const Offset(0, 6),
      ),
    ],
  );


  Widget _icon(String icon, Color bg) {
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            bg,
            bg.withOpacity(0.6),
          ],
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: SvgPicture.asset(
          icon,
          height: 22,
          colorFilter: const ColorFilter.mode(
            Color(0xff3D5AFE), // 👈 blue tint
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
  

  Map<String, dynamic> _listArgs({
    required String sectionTitle,
    required String statusType,
  }) {
    int keyType = 0;

    if (sectionTitle == "Android Key") {
      keyType = 1; // new key
    } else if (sectionTitle == "Running Key") {
      keyType = 2;
    } else if (sectionTitle == "iPhone Available") {
      keyType = 3; // agar backend me hai
    }

    return {
      "type": statusType.toLowerCase(), // active / lock / remove
      "key_type": keyType,
    };
  }
}
