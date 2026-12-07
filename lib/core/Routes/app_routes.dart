import 'package:flutter/material.dart';
import 'package:quran_proj/core/routes/app_routes_name.dart';
import 'package:quran_proj/feature/main/main_screen.dart';
import 'package:quran_proj/feature/quran/data/surah_details_args.dart';
import 'package:quran_proj/feature/quran/surah_details_screen.dart';
import 'package:quran_proj/feature/splash/splash_screen.dart';

abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutesName.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case AppRoutesName.main:
        return MaterialPageRoute(builder: (_) => const MainScreen());
      case AppRoutesName.surahDetails:
        final args = settings.arguments as SurahDetailsArgs;
        return MaterialPageRoute(
          builder: (_) => SurahDetailsScreen(
            surah: args.surah,
            initialAyah: args.ayah,
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('الصفحة غير موجودة')),
          ),
        );
    }
  }
}
