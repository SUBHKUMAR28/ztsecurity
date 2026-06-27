import 'package:get/get.dart';
import 'package:ZTSecurity/account/manage_accounts/manage_account_controlller.dart';

class ManageAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ManageAccountController>(() => ManageAccountController());
  }
}
