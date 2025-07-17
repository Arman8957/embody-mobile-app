import 'package:get/get.dart';
import 'package:michaelcurranmc/features/screen/wellcome_page.dart';
import 'package:michaelcurranmc/features/splasho_screen/screen/splasho_screen.dart'
    show SplashoScreen;

class AppRoute {
  static String loginScreen = "/loginScreen";
  static String splashoScreen = "/splashoScreen";

  static String getLoginScreen() => loginScreen;
  static String getSplashoScreen() => splashoScreen;

  static List<GetPage> routes = [
    GetPage(name: loginScreen, page: () => const LoginScreen()),
    GetPage(name: splashoScreen, page: () => const SplashoScreen()),
  ];
}
