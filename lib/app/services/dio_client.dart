import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ZTSecurity/app/routes/app_routes.dart';
import 'package:ZTSecurity/app/services/retailer_api.dart';

class ApiClient {
  ApiClient._();

  static final GetStorage _box = GetStorage();
  static bool _isLoggingOut = false;

  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: RetailerAPI.baseUrl,
      connectTimeout: const Duration(seconds: 40),
      receiveTimeout: const Duration(seconds: 40),
      sendTimeout: const Duration(seconds: 40),
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      validateStatus: (status) {
        return status != null && status < 500;
      },
    ),
  )..interceptors.addAll([
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = _box.read("token");

          print("\nAPI REQUEST");
          print("URL: ${options.uri}");
          print("METHOD: ${options.method}");
          print("TOKEN: $token");

          if (token != null && token.toString().isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }

          print("HEADERS: ${options.headers}\n");
          return handler.next(options);
        },
      ),
      InterceptorsWrapper(
        onResponse: (response, handler) async {
          print("\nAPI RESPONSE");
          print("URL: ${response.requestOptions.uri}");
          print("STATUS: ${response.statusCode}");
          print("DATA: ${response.data}\n");

          final isLoginRequest =
              response.requestOptions.uri.toString().contains(RetailerAPI.login);

          // Login API par 401 ka matlab wrong id/password hai, token expired nahi.
          if (!isLoginRequest && response.statusCode == 401) {
            print("TOKEN EXPIRED (STATUS 401)");
            await _handleLogout();
            return handler.reject(
              DioException(
                requestOptions: response.requestOptions,
                response: response,
                type: DioExceptionType.badResponse,
              ),
            );
          }

          if (!isLoginRequest &&
              response.data is Map &&
              response.data["success"] == false &&
              (response.data["message"] ?? "")
                  .toString()
                  .toLowerCase()
                  .contains("token")) {
            print("TOKEN EXPIRED (MESSAGE MATCH)");
            await _handleLogout();
            return handler.reject(
              DioException(
                requestOptions: response.requestOptions,
                response: response,
                type: DioExceptionType.badResponse,
              ),
            );
          }

          return handler.next(response);
        },
      ),
      InterceptorsWrapper(
        onError: (e, handler) async {
          print("\nAPI ERROR");
          print("URL: ${e.requestOptions.uri}");
          print("TYPE: ${e.type}");
          print("STATUS: ${e.response?.statusCode}");
          print("DATA: ${e.response?.data}\n");

          final isLoginRequest =
              e.requestOptions.uri.toString().contains(RetailerAPI.login);

          if (!isLoginRequest && e.response?.statusCode == 401) {
            print("TOKEN EXPIRED (ERROR BLOCK)");
            await _handleLogout();
          }

          if (e.type == DioExceptionType.connectionTimeout ||
              e.type == DioExceptionType.receiveTimeout) {
            Get.snackbar(
              "Server Issue",
              "Request timeout. Please try again.",
              snackPosition: SnackPosition.BOTTOM,
            );
          }

          return handler.next(e);
        },
      ),
    ]);

  static void attachToken() {
    final token = _box.read("token");

    print("ATTACH TOKEN CALLED: $token");

    if (token != null && token.toString().isNotEmpty) {
      dio.options.headers["Authorization"] = "Bearer $token";
    } else {
      dio.options.headers.remove("Authorization");
    }
  }

  static Future<void> _handleLogout() async {
    if (_isLoggingOut) {
      print("Logout already in progress...");
      return;
    }

    _isLoggingOut = true;

    try {
      print("\nLOGOUT START");
      await _box.erase();
      dio.options.headers.remove("Authorization");

      Get.offAllNamed(AppRoutes.LOGIN, predicate: (_) => false);

      Future.delayed(const Duration(milliseconds: 300), () {
        Get.snackbar(
          "Session Expired",
          "Please login again",
          snackPosition: SnackPosition.BOTTOM,
        );
      });

      print("LOGOUT DONE\n");
    } catch (e) {
      print("LOGOUT ERROR: $e");
    } finally {
      _isLoggingOut = false;
    }
  }
}
