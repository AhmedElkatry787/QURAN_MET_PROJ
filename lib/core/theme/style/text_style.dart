import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/theme/colors/app_colors.dart';


abstract final class AppTextStyles {
  static TextStyle get pageTitle => TextStyle(
    fontFamily: 'Amiri',
    fontWeight: FontWeight.w700,
    fontSize: 30.sp,
    color: AppColors.gold,
  );

  static TextStyle get cardTitle => TextStyle(
    fontFamily: 'Amiri',
    fontWeight: FontWeight.w700,
    fontSize: 26.sp,
    color: AppColors.text,
  );

  static TextStyle get dhikr => TextStyle(
    fontFamily: 'Amiri',
    fontSize: 21.sp,
    color: AppColors.text,
  );


  static TextStyle get sectionTitle => TextStyle(
    fontFamily: 'Tajawal',
    fontWeight: FontWeight.w700,
    fontSize: 14.sp,
    color: AppColors.gold,
  );

  static TextStyle get rowLabel => TextStyle(
    fontFamily: 'Tajawal',
    fontWeight: FontWeight.w700,
    fontSize: 16.sp,
    color: AppColors.text,
  );

  static TextStyle get body => TextStyle(
    fontFamily: 'Tajawal',
    fontSize: 14.sp,
    color: AppColors.muted,
  );

  static TextStyle get caption => TextStyle(
    fontFamily: 'Tajawal',
    fontSize: 13.sp,
    color: AppColors.muted,
  );

  static TextStyle get small => TextStyle(
    fontFamily: 'Tajawal',
    fontSize: 12.sp,
    color: AppColors.muted,
  );

  static TextStyle get button => TextStyle(
    fontFamily: 'Tajawal',
    fontWeight: FontWeight.w700,
    fontSize: 14.sp,
    color: AppColors.background,
  );
}