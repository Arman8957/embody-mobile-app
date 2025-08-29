import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:michaelcurranmc/features/auth/screen/forgor_password_screen.dart';
import 'package:michaelcurranmc/features/auth/screen/forgot_otp_page.dart';
import 'package:michaelcurranmc/features/auth/screen/password_change_succes.dart';
import 'package:michaelcurranmc/features/auth/screen/rest_password_screen.dart';
import 'package:michaelcurranmc/features/bottom_nav_bar/screen/bottom_nav_bar.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/basic_info_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/experience_level_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/info_tooltip_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/onboarding_skills_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/train_selection_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/workout_frequency_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/wellcome_page.dart';
import 'package:michaelcurranmc/features/splasho_screen/screen/splasho_screen.dart';

class AppRoute {
  static String loginScreen = "/loginScreen";
  static String splashoScreen = "/splashoScreen";
  static String bottomNavBar = "/bottomNavBar";
   static String homepage = "/home";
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
  static String getHomepage() => homepage;

}
