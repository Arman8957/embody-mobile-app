import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/routes/app_pages.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';
import 'package:michaelcurranmc/features/auth/forgor_password_screen.dart';
import 'package:michaelcurranmc/features/auth/password_change_succes.dart';
import 'package:michaelcurranmc/features/auth/rest_password_screen.dart';
import 'package:michaelcurranmc/features/bottom_nav_bar/screen/bottom_nav_bar.dart';
import 'package:michaelcurranmc/features/info/info_tooltip_screen.dart';
import 'package:michaelcurranmc/features/info/basic_info_screen.dart';
import 'features/auth/login_page.dart';
import 'features/auth/forgot_otp_page.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      getPages: AppPages.routes
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => BottomNavbar()),
        GetPage(name: '/login', page: () => const LoginPage()),
        GetPage(name: '/info-tooltip', page: () => const InfoTooltipScreen()),
        GetPage(name: '/basic-info', page: () => const BasicInfoScreen()),
        GetPage(
          name: '/forgot-password',
          page: () => const ForgotPasswordScreen(),
        ),
        GetPage(
          name: '/forgot-otp-page',
          page: () => ForgotOtpPage(email: Get.arguments),
        ),
        GetPage(
          name: '/reset-password',
          page: () => const ResetPasswordScreen(),
        ),
        GetPage(name: '/success-screen', page: () => const SuccessScreen()),
        // GetPage(name: '/bottom-nav-bar', page: () => BottomNavbar()),
      ],
    );
  }
}
