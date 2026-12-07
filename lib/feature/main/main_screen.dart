import 'package:flutter/material.dart';
import 'package:quran_proj/feature/adhkar/adhkar_screen.dart';
import 'package:quran_proj/feature/home/home_screen.dart';
import 'package:quran_proj/feature/main/widgets/app_bottom_nav.dart';
import 'package:quran_proj/feature/quran/quran_screen.dart';
import 'package:quran_proj/feature/tasbeeh/tasbeeh_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  static const home = 0;
  static const quran = 1;
  static const adhkar = 2;
  static const tasbeeh = 3;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = MainScreen.home;

  void _openTab(int index) => setState(() => _currentIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: _currentIndex,
          children: [
            HomeScreen(onOpenTab: _openTab),
            const QuranScreen(),
            const AdhkarScreen(),
            const TasbeehScreen(),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: _openTab,
      ),
    );
  }
}
