import 'package:get/get.dart';
import 'package:michaelcurranmc/features/auth/screen/forgor_password_screen.dart';
import 'package:michaelcurranmc/features/auth/screen/password_change_succes.dart';
import 'package:michaelcurranmc/features/auth/screen/rest_password_screen.dart';
import 'package:michaelcurranmc/features/auth/screen/forgot_otp_page.dart';
import 'package:michaelcurranmc/features/auth/screen/singup_page.dart';
import 'package:michaelcurranmc/features/bottom_nav_bar/screen/bottom_nav_bar.dart';
import 'package:michaelcurranmc/features/home/home_workouts/screen/home_page.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/info_tooltip_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/basic_info_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/experience_level_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/onboarding_skills_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/train_selection_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/wellcome_page.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/editprofile.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/profile_overview.dart';
import 'package:michaelcurranmc/features/splasho_screen/screen/splasho_screen.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';

class AppPages {
  static List<GetPage> routes = [
    GetPage(name: AppRoute.loginScreen, page: () => const LoginScreen()),
    GetPage(name: AppRoute.splashoScreen, page: () => const SplashoScreen()),
    GetPage(name: AppRoute.bottomNavBar, page: () => BottomNavbar()),
    GetPage(name: AppRoute.homepage, page: () => HomePage()),
    GetPage(name: AppRoute.forgotPassword, page: () => const ForgotPasswordScreen()),
    GetPage(
      name: AppRoute.forgotOtpPage,
      page: () => ForgotOtpPage(email: Get.arguments),
    ),
    GetPage(
      name: AppRoute.resetPassword,
      page: () => const ResetPasswordScreen(),
    ),
    GetPage(name: AppRoute.successScreen, page: () => const SuccessScreen()),
    GetPage(name: AppRoute.infoTooltip, page: () => const InfoTooltipScreen()),
    GetPage(name: AppRoute.basicInfo, page: () => BasicInfoScreen()),
    GetPage(
      name: AppRoute.goalSelection,
      page: () => const GoalSelectionScreen(),
    ),
    GetPage(
      name: AppRoute.experienceLevel,
      page: () => const ExperienceLevelScreen(),
    ),
    GetPage(
      name: AppRoute.workoutFrequency,
      page: () => const WorkoutTypeScreen(),
    ),
    GetPage(name: AppRoute.workoutType, page: () => const WorkoutTypeScreen()),
    //GetPage(name: '/login', page: () => LoginPage()),
    GetPage(name: '/profile', page: () => ProfileOverview()),
    GetPage(name: '/edit-profile', page: () => EditProfileScreen()),
    GetPage(name: '/signup', page: () => SingupPage()),

    // GetPage(name: emailsent, page: () => OTPScreen()),
  ];
}
