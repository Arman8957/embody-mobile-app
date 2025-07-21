import 'package:get/get.dart';
import 'package:michaelcurranmc/features/bottom_nav_bar/screen/bottom_nav_bar.dart';
import 'package:michaelcurranmc/features/screen/wellcome_page.dart';
import 'package:michaelcurranmc/features/splasho_screen/screen/splasho_screen.dart'
    show SplashoScreen;

class AppRoute {
  static String loginScreen = "/loginScreen";
  static String splashoScreen = "/splashoScreen";
  static String bottomNavBar = "/bottomNavBar";

  static String getLoginScreen() => loginScreen;
  static String getSplashoScreen() => splashoScreen;
  static String getBottomNavBar() => bottomNavBar;

  static List<GetPage> routes = [
    GetPage(name: loginScreen, page: () => const LoginScreen()),
    GetPage(name: splashoScreen, page: () => const SplashoScreen()),
    GetPage(name: bottomNavBar, page: () => BottomNavbar()),
  ];
}
