import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Add this import
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/controllers/profile_controller.dart';
import 'package:michaelcurranmc/routes/app_pages.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await _configureStripe();

  await StorageService.init(); // ✅ very important
  Get.lazyPut(() => ProfileController(), fenix: true);
  runApp(const MyApp());
}

Future<void> _configureStripe() async {
  try {
    await dotenv.load(fileName: '.env');
  } catch (e, stack) {
    FlutterError.reportError(FlutterErrorDetails(
      exception: FlutterError('Failed to load .env: $e'),
      stack: stack,
      library: 'main.dart',
      informationCollector: () sync* {
        yield DiagnosticsNode.message('Ensure .env is listed under flutter assets.');
      },
    ));
    return;
  }

  final publishableKey = dotenv.env['STRIPE_PUBLISHABLE_KEY']?.trim();
  final returnScheme = dotenv.env['STRIPE_RETURN_URL_SCHEME']?.trim();
  final merchantId = dotenv.env['STRIPE_MERCHANT_IDENTIFIER']?.trim();

  if (publishableKey == null || publishableKey.isEmpty) {
    FlutterError.reportError(FlutterErrorDetails(
      exception: FlutterError('Missing STRIPE_PUBLISHABLE_KEY in .env'),
      library: 'main.dart',
      informationCollector: () sync* {
        yield DiagnosticsNode.message('Stripe not initialised: add STRIPE_PUBLISHABLE_KEY to .env');
      },
    ));
    return;
  }

  Stripe.publishableKey = publishableKey;
  final scheme = (returnScheme == null || returnScheme.isEmpty)
      ? 'flutterstripe'
      : returnScheme;
  Stripe.urlScheme = scheme;
  if (merchantId != null && merchantId.isNotEmpty) {
    Stripe.merchantIdentifier = merchantId;
  }

  try {
    await Stripe.instance.applySettings();
  } on StripeException catch (e, stack) {
    FlutterError.reportError(FlutterErrorDetails(
      exception: FlutterError('Stripe configuration failed: $e'),
      stack: stack,
      library: 'main.dart',
      informationCollector: () sync* {
        yield DiagnosticsNode.message('Check Stripe keys and merchant identifier.');
      },
    ));
  }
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
