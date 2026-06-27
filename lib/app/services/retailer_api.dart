

// class RetailerAPI {

//   static String baseUrl = "https://lockpepro.com";

//   // static String login = "$baseUrl/api/v1/user/login";
//   // ✅ NEW APIs
//   static String login = "$baseUrl/api/v1/auth/login";
//   static String registerVendor = "$baseUrl/api/v1/auth/vendor/create-form";

//   static String getDashBoard = "$baseUrl/api/dashboard";
//   static String customerAdd = "$baseUrl/api/customers/customerAdd";
//   // static String customersListingV2 = "$baseUrl/api/customers/getAllCustomer";
//   static String customersListingV2 =
//       "$baseUrl/api/customers/getAllCustomerWithDevices";

//   static String sendDeviceCommand = "$baseUrl/api/mdm/device/sendCommand";

//   // ✅ NEW LOCATION API
//   static String deviceLocation(String deviceId) =>
//       "$baseUrl/api/mdm/devices/$deviceId/location";

//   static String getProfile = "$baseUrl/api/v1/auth/profile";
//   static String updateProfile =
//       "$baseUrl/api/v1/auth/vendor/update";

//   static String changePassword = "$baseUrl/api/v1/auth/change-password";

//   static String changePasswordAdmin = "$baseUrl/api/v1/auth/change-password-admin";

//   static String keyDetail = "$baseUrl/api/dashboard/key-summary";

//   static String keyLedger = "$baseUrl/api/keys/ledger";

//   static String updateFrpEmail =
//       "$baseUrl/api/v1/auth/frp-email/update";

//   static String addRetailer = "$baseUrl/api/v1/auth/register/vendor";

//   static String uploadProfilePicture = "$baseUrl/api/v1/auth/upload/profile";

//   static String uploadIdPicture = "$baseUrl/api/v1/auth/upload/id";

//   // Toggle endpoint doesn't exist — use updateRetailer instead
//   // static String toggleRetailerStatus() => "$baseUrl/api/v1/auth/vendor/toggle";
//   static String updateRetailerStatus(String id) => "$baseUrl/api/v1/auth/vendor/update/$id";

//   static String getRetailerDetails(String id) => "$baseUrl/api/v1/auth/vendor/$id";

//   static String updateRetailer(String id) => "$baseUrl/api/v1/auth/vendor/update/$id";

//   static String getDistributorKeyTransactions({
//     required String keyType,
//     int page = 1,
//     int limit = 20,
//   }) => "$baseUrl/api/keys/transactions?type=$keyType&page=$page&limit=$limit";

//   static String deviceQr(String deviceId) => "$baseUrl/api/v1/device/$deviceId/qr";

//   static String keyDetails(String keyId) => "$baseUrl/api/keys/$keyId";

//   static String updateKey(String keyId) => "$baseUrl/api/keys/$keyId";

//   static String lockDevice = "$baseUrl/api/mdm/device/lock";

//   static String unlockDevice = "$baseUrl/api/mdm/device/unlock";

//   static String devicesList = "$baseUrl/api/mdm/devices";

//   static String removeKey(String keyDocId) => "$baseUrl/api/keys/$keyDocId";

//   static String getUpcomingEmis = "$baseUrl/api/customers/upcomingEmis";

//   static String updateEmi(String emiId) => "$baseUrl/api/customers/emi/$emiId";
// }



class RetailerAPI {

  static String baseUrl = "https://lockpepro.com";

  // static String login = "$baseUrl/api/v1/user/login";
  // ✅ NEW APIs
  static String login = "$baseUrl/api/v1/auth/login";
  static String registerVendor = "$baseUrl/api/v1/auth/vendor/create-form";

  static String getDashBoard = "$baseUrl/api/dashboard";
  static String customerAdd = "$baseUrl/api/customers/customerAdd";
  // static String customersListingV2 = "$baseUrl/api/customers/getAllCustomer";
  static String customersListingV2 =
      "$baseUrl/api/customers/getAllCustomerWithDevices";

  static String sendDeviceCommand = "$baseUrl/api/mdm/device/sendCommand";

  // ✅ NEW LOCATION API
  static String deviceLocation(String deviceId) =>
      "$baseUrl/api/mdm/devices/$deviceId/location";

  static String getProfile = "$baseUrl/api/v1/auth/profile";
  static String updateProfile =
      "$baseUrl/api/v1/auth/vendor/update";

  static String changePassword = "$baseUrl/api/v1/auth/change-password";

  static String changePasswordAdmin = "$baseUrl/api/v1/auth/change-password-admin";

  static String keyDetail = "$baseUrl/api/dashboard/key-summary";

  static String keyLedger = "$baseUrl/api/keys/ledger";

  static String updateFrpEmail =
      "$baseUrl/api/v1/auth/frp-email/update";

  static String addRetailer = "$baseUrl/api/v1/auth/register/vendor";

  static String uploadProfilePicture = "$baseUrl/api/v1/auth/upload/profile";

  static String uploadIdPicture = "$baseUrl/api/v1/auth/upload/id";

  static String toggleRetailerStatus() => "$baseUrl/api/v1/auth/vendor/toggle-active";

  static String getRetailerDetails(String id) => "$baseUrl/api/v1/auth/vendor/$id";

  static String updateRetailer(String id) => "$baseUrl/api/v1/auth/vendor/update/$id";

  static String getDistributorKeyTransactions({
    required String keyType,
    int page = 1,
    int limit = 20,
  }) => "$baseUrl/api/keys/transactions?type=$keyType&page=$page&limit=$limit";

  static String deviceQr(String deviceId) => "$baseUrl/api/v1/device/$deviceId/qr";

  static String keyDetails(String keyId) => "$baseUrl/api/keys/$keyId";

  static String updateKey(String keyId) => "$baseUrl/api/keys/$keyId";

  static String lockDevice = "$baseUrl/api/mdm/device/lock";

  static String unlockDevice = "$baseUrl/api/mdm/device/unlock";

  static String devicesList = "$baseUrl/api/mdm/devices";

  static String removeKey(String keyDocId) => "$baseUrl/api/keys/$keyDocId";

  static String getUpcomingEmis = "$baseUrl/api/customers/upcomingEmis";

  static String updateEmi(String emiId) => "$baseUrl/api/customers/emi/$emiId";
}

