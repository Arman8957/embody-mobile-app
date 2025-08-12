import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:michaelcurranmc/features/bottom_nav_bar/screen/bottom_nav_bar.dart';

import 'package:michaelcurranmc/features/profile/UserProfile/screens/settings.dart';
import 'package:michaelcurranmc/features/screen/mail_otp.dart';

import 'package:michaelcurranmc/features/screen/wellcome_page.dart';
import 'package:michaelcurranmc/features/splasho_screen/screen/splasho_screen.dart';

class AppRoute {
  static String loginScreen = "/loginScreen";
  static String splashoScreen = "/splashoScreen";
  static String bottomNavBar = "/bottomNavBar";
  static const splash = '/';
  static const login = '/login';
  static const forgotPassword = '/forgot-password';
  static const forgotOtpPage = '/forgot-otp-page';
  static const resetPassword = '/reset-password';
  static const successScreen = '/success-screen';
  static const infoTooltip = '/info-tooltip';
  static const basicInfo = '/basic-info';
  static const goalSelection = '/goal-selection';
  static const experienceLevel = '/experience-level';
  static const workoutFrequency = '/workout-frequency';
  static const workoutType = '/workout-type';
  // static const emailsent = '/emailsent';

  static String getLoginScreen() => loginScreen;
  static String getSplashoScreen() => splashoScreen;
  // static String getemailsent() => emailsent;
  static String getBottomNavBar() => bottomNavBar;

  static List<GetPage> routes = [
    GetPage(name: loginScreen, page: () => const LoginScreen()),
    GetPage(name: splashoScreen, page: () => const SplashoScreen()),
    GetPage(name: bottomNavBar, page: () => BottomNavbar()),
    // GetPage(name: emailsent, page: () => OTPScreen()),
  ];
}
