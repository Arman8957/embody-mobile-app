// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:michaelcurranmc/core/bindings/controller_binder.dart';
// import 'package:michaelcurranmc/core/utils/theme/theme.dart';
// import 'package:michaelcurranmc/routes/app_pages.dart';
// import 'package:michaelcurranmc/routes/app_routes.dart';

// class App extends StatelessWidget {
//   const App({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       debugShowCheckedModeBanner: false,
//       initialRoute: AppRoute.getSplashoScreen(),
//       getPages: AppPages.routes,
//       initialBinding: ControllerBinder(),
//       themeMode: ThemeMode.system,
//       theme: AppTheme.lightTheme,
//       darkTheme: AppTheme.darkTheme,
//       builder: (_, child) {
//         return GetMaterialApp(
//           debugShowCheckedModeBanner: false,
//           initialRoute: AppRoute.getSplashoScreen(),
//           // initialRoute: AppRoute.getBottomNavBar(),
//           getPages: AppPages.routes,
//           initialBinding: ControllerBinder(),
//           themeMode: ThemeMode.system,
//           theme: AppTheme.lightTheme,
//           darkTheme: AppTheme.darkTheme,
//         );
//       },
//     );
//   }
// }
