import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import 'package:venture_edu_pro/bindings/splash_binding/splash_binding.dart';
import 'package:venture_edu_pro/core/routes/get_pages.dart';
import 'package:venture_edu_pro/theme/app_theme.dart';
import 'package:venture_edu_pro/apihelper/dependencies/dependencies.dart' as dep;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
   Get.put(UserData());
  await GetStorage.init();

  await GetStorage.init('loginData');

  await GetStorage.init('profileData');
  await GetStorage.init('teacherProfileData');

  
  await GetStorage.init('onboardingVal');
  await GetStorage.init('loginTime');
  await GetStorage.init('baseUrl');
  await ScreenUtil.ensureScreenSize();
  dep.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.portraitUp,
          DeviceOrientation.portraitDown,
        ]);
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          initialBinding: SplashBinding(),
          initialRoute: PageRoutes.INITIAL,
          getPages: PageRoutes.routes,
          theme: AppTheme.lightTheme,
          themeMode: ThemeMode.light,
        );
      },
    );
  }
}
