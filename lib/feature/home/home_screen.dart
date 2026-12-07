import 'package:flutter/material.dart';
import 'package:quran_proj/core/theme/colors/app_colors.dart';
import 'package:quran_proj/feature/home/home_screen.dart';
import 'package:quran_proj/feature/home/widgets/app_bottom_nav.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  static const _pages = [
    HomeScreen(),
    Center(child: Text('القرآن', style: TextStyle(color: AppColors.text))),
    Center(child: Text('الأذكار', style: TextStyle(color: AppColors.text))),
    Center(child: Text('السبحة', style: TextStyle(color: AppColors.text))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(index: _currentIndex, children: _pages),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}