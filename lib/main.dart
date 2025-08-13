import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/routes/app_pages.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoute.splashoScreen,
      getPages: AppPages.routes,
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
  }
}
