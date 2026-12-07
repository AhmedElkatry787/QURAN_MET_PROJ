import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/theme/colors/app_colors.dart';
import 'package:quran_proj/core/Routes/app_routes_name.dart';
import 'package:quran_proj/core/Routes/app_routes.dart';
import 'package:quran_proj/feature/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(scaffoldBackgroundColor: AppColors.background),
        initialRoute: AppRoutesName.splash,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}