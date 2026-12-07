import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/routes/app_routes.dart';
import 'package:quran_proj/core/routes/app_routes_name.dart';
import 'package:quran_proj/core/storage/app_prefs.dart';
import 'package:quran_proj/core/theme/colors/app_colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppPrefs.init();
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
        theme: ThemeData(
          brightness: Brightness.dark,
          fontFamily: 'Tajawal',
          scaffoldBackgroundColor: AppColors.background,
          colorScheme: const ColorScheme.dark(
            primary: AppColors.gold,
            onPrimary: AppColors.background,
            secondary: AppColors.gold,
            surface: AppColors.surface,
            onSurface: AppColors.text,
          ),
          bottomSheetTheme: const BottomSheetThemeData(
            backgroundColor: AppColors.surface,
            dragHandleColor: AppColors.border,
          ),
          snackBarTheme: const SnackBarThemeData(
            backgroundColor: AppColors.surface,
            contentTextStyle: TextStyle(
              fontFamily: 'Tajawal',
              color: AppColors.text,
            ),
            behavior: SnackBarBehavior.floating,
          ),
        ),
        builder: (context, child) => Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        ),
        initialRoute: AppRoutesName.splash,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
