import 'package:get/get.dart';
import 'package:michaelcurranmc/features/auth/conctroller/basic_info_controllers.dart';
import 'package:michaelcurranmc/features/auth/forgor_password_screen.dart';
import 'package:michaelcurranmc/features/auth/password_change_succes.dart';
import 'package:michaelcurranmc/features/auth/rest_password_screen.dart';
import 'package:michaelcurranmc/features/auth/login_page.dart';
import 'package:michaelcurranmc/features/auth/forgot_otp_page.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/info_tooltip_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/basic_info_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/experience_level_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/onboarding_skills_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/train_selection_screen.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/workout_frequency_screen.dart';
import 'package:michaelcurranmc/features/splasho_screen/screen/splasho_screen.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(name: AppRoutes.splash, page: () => const SplashoScreen()),
    GetPage(name: AppRoutes.login, page: () => const LoginPage()),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordScreen(),
    ),
    GetPage(
      name: AppRoutes.forgotOtpPage,
      page: () => ForgotOtpPage(email: Get.arguments),
    ),
    GetPage(
      name: AppRoutes.resetPassword,
      page: () => const ResetPasswordScreen(),
    ),
    GetPage(name: AppRoutes.successScreen, page: () => const SuccessScreen()),
    GetPage(name: AppRoutes.infoTooltip, page: () => const InfoTooltipScreen()),
    GetPage(
      name: AppRoutes.basicInfo,
      page: () => BasicInfoScreen(),
      binding: BindingsBuilder(() {
        Get.put(BasicInfoController());
      }),
    ),
    GetPage(name: AppRoutes.goalSelection, page: () => GoalSelectionScreen()),
    GetPage(
      name: AppRoutes.experienceLevel,
      page: () => ExperienceLevelScreen(),
    ),
    GetPage(
      name: AppRoutes.workoutFrequency,
      page: () => const WorkoutFrequencyScreen(),
    ),
    GetPage(name: AppRoutes.workoutType, page: () => const WorkoutTypeScreen()),
  ];
}
