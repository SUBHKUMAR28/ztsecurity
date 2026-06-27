import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ZTSecurity/app/routes/app_routes.dart';
import 'package:ZTSecurity/app/services/dio_client.dart';
import 'app/routes/app_pages.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  /// ✅ attach token
  ApiClient.attachToken();

  /// 🔥 WRAP APP (ONLY CHANGE)
  runApp(
    const ZLockApp(),
  );
}




class ZLockApp extends StatelessWidget {
  const ZLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_ , child) {
        return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "ZTSecurity",
      initialRoute: AppRoutes.SPLASH,
      getPages: AppPages.routes,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
    );
      },
      // child: const HomePage(title: 'First Method'),
    );
    
    
  }
}