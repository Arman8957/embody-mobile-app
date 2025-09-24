import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Add this import
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/controllers/profile_controller.dart';

import 'package:michaelcurranmc/routes/app_pages.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init(); // ✅ very important
  Get.lazyPut(() => ProfileController(), fenix: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    //Set the fit size (fill in the screen), depending on the device size
    return ScreenUtilInit(
      designSize: const Size(375, 812), // Adjust as per your design
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: AppRoute.splashoScreen,
          getPages: AppPages.routes,
          // The commented-out routes block is preserved as it was in the original code.
          // getPages: [
          //   GetPage(name: '/', page: () => SplashoScreen()),
          //   GetPage(name: '/login', page: () => const LoginPage()),
          //   GetPage(name: '/info-tooltip', page: () => const InfoTooltipScreen()),
          //   GetPage(name: '/basic-info', page: () => BasicInfoScreen()),
          //   GetPage(
          //     name: '/forgot-password',
          //     page: () => const ForgotPasswordScreen(),
          //   ),
          //   GetPage(
          //     name: '/forgot-otp-page',
          //     page: () => ForgotOtpPage(email: Get.arguments),
          //   ),
          //   GetPage(
          //     name: '/reset-password',
          //     page: () => const ResetPasswordScreen(),
          //   ),
          //   GetPage(name: '/success-screen', page: () => const SuccessScreen()),
          // ],
        );
      },
    );
  }
}
