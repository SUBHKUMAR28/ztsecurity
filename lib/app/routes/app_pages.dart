import 'package:get/get.dart';
import 'package:ZTSecurity/account/account_page.dart';
import 'package:ZTSecurity/account/manage_accounts/retail_manage_account.dart';
import 'package:ZTSecurity/account/widget/account_binding.dart';
import 'package:ZTSecurity/app/binding/auth_binding.dart';
import 'package:ZTSecurity/app/binding/manage_account_binding.dart';
import 'package:ZTSecurity/app/routes/app_routes.dart';
import 'package:ZTSecurity/enter_pin_page.dart';
import 'package:ZTSecurity/modules/distributor/dashboard/dashboard_distributor.dart';
import 'package:ZTSecurity/modules/distributor/dashboard/distributor_dash_controller.dart';
import 'package:ZTSecurity/modules/retailer/dashboard/dashboard_retailer.dart';
import 'package:ZTSecurity/modules/retailer/dashboard/retailer_dashboard_controller.dart';
import 'package:ZTSecurity/modules/splash/splash_binding.dart';
import 'package:ZTSecurity/modules/two_factor_auth/two_factor_auth_screen.dart';
import '../../modules/splash/splash_screen.dart';
// import '../../modules/auth/role/role_screen.dart';
import '../../modules/auth/login/login_screen.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.SPLASH,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),
    // GetPage(
    //   name: AppRoutes.ROLE,
    //   page: () => RoleScreen(),
    // ),
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => LoginScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.DASH_RETAILER,
      page: () => RetailerDashboard(),
      binding: BindingsBuilder(() {
        if (Get.isRegistered<RetailerDashboardController>()) {
          Get.delete<RetailerDashboardController>(force: true);
        }
        Get.put(RetailerDashboardController());
      }),
    ),
    GetPage(
      name: AppRoutes.DASH_DISTRIBUTOR,
      page: () => DistributorDashboard(),
      binding: BindingsBuilder(() {
        if (Get.isRegistered<DistributorDashController>()) {
          Get.delete<DistributorDashController>(force: true);
        }
        Get.put(DistributorDashController());
      }),
    ),
    GetPage(
      name: AppRoutes.DASH_SUB_DISTRIBUTOR,
      page: () => DistributorDashboard(),
      binding: BindingsBuilder(() {
        if (Get.isRegistered<DistributorDashController>()) {
          Get.delete<DistributorDashController>(force: true);
        }
        Get.put(DistributorDashController());
      }),
    ),
    GetPage(
      name: AppRoutes.RETAIL_ACCOUNT_PAGE,
      page: () => RetailAccountPage(),
      binding: AccountBinding(),
    ),
    GetPage(
      name: AppRoutes.DISTRIBUTOR_ACCOUNT_PAGE,
      page: () => DistributorAccountPage(),
    ),
    GetPage(
      name: AppRoutes.MANAGE_ACCOUNT,
      page: () => const ManageAccountScreen(),
      binding: ManageAccountBinding(),
    ),
    GetPage(
      name: AppRoutes.TWO_FACTOR_AUTH,
      page: () =>  TwoFactorScreen(),
      // binding: ManageAccountBinding(),
    ),
    GetPage(
      name: AppRoutes.ENTER_MPIN,
      page: () => EnterPinPage(),
    ),

    GetPage(
      name: AppRoutes.CREATE_MPIN,
      page: () => CreatePinPage(),
    ),
  ];
}
