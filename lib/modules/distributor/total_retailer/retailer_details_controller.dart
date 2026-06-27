import 'package:get/get.dart';
import 'package:ZTSecurity/app/services/distributor_key_transfer_service.dart';
import 'package:ZTSecurity/app/services/distributor_retailer_details_service.dart';
import 'package:ZTSecurity/model/key_transfer_models.dart';
import 'package:ZTSecurity/model/retailer_details_response.dart';
import 'package:ZTSecurity/modules/distributor/total_retailer/retailer_model.dart';

class RetailerDetailsController extends GetxController {
  final String retailerId;
  final RetailerModel? retailer; // ✅ NEW

  RetailerDetailsController({required this.retailerId,this.retailer});

  final isLoading = true.obs;
  final error = ''.obs;

  final details = Rxn<RetailerDetailsData>();

  final _service = DistributorRetailerDetailsService();

  final isTransferring = false.obs;

  final _transferService = DistributorKeyTransferService();

  @override
  void onInit() {
    super.onInit();
    if (retailer != null) {
      details.value = RetailerDetailsData(
        retailerId: retailer!.retailerId,
        customId: retailer!.customId,
        retailerCode: retailer!.id,
        retailerName: retailer!.name,
        mobile: retailer!.mobile,
        email: retailer!.email,
        state: retailer!.state,
        balance: retailer!.balance,
        status: retailer!.isActive.value,
        ownerName: retailer!.name,
        createdAt: retailer!.createdAt,
        image: retailer!.image, // optional (already in listing if added)
      );
    }
    isLoading.value = false;

    // fetchDetails();
  }

  Future<void> fetchDetails() async {
    isLoading.value = true;
    error.value = '';

    try {
      final resp = await _service.getRetailerDetails(retailerId);

      if (resp == null || resp.status != 200 || resp.data == null) {
        error.value = "Failed to load retailer details";
        return;
      }

      details.value = resp.data!;
    } finally {
      isLoading.value = false;
    }
  }

}
