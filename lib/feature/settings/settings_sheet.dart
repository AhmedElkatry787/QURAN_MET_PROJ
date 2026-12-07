import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/storage/app_prefs.dart';
import 'package:quran_proj/core/theme/colors/app_colors.dart';
import 'package:quran_proj/core/theme/style/text_style.dart';
import 'package:quran_proj/core/utils/arabic_numbers.dart';

Future<void> showSettingsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (context) => const SettingsSheet(),
  );
}

class SettingsSheet extends StatefulWidget {
  const SettingsSheet({super.key});

  @override
  State<SettingsSheet> createState() => _SettingsSheetState();
}

class _SettingsSheetState extends State<SettingsSheet> {
  double _fontSize = AppPrefs.fontSize;

  void _setFontSize(double value) {
    setState(() => _fontSize = value);
    AppPrefs.setFontSize(value);
  }

  void _resetAdhkar() {
    final messenger = ScaffoldMessenger.of(context);
    AppPrefs.resetAdhkar();
    Navigator.pop(context);
    messenger.showSnackBar(
      const SnackBar(content: Text('تمت إعادة ضبط أذكار اليوم')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('الإعدادات', style: AppTextStyles.pageTitle),
            SizedBox(height: 16.h),
            Row(
              children: [
                Text('حجم خط المصحف', style: AppTextStyles.rowLabel),
                const Spacer(),
                Text(
                  toArabicDigits(_fontSize.round()),
                  style: AppTextStyles.sectionTitle,
                ),
              ],
            ),
            Slider(
              min: AppPrefs.minFontSize,
              max: AppPrefs.maxFontSize,
              divisions: ((AppPrefs.maxFontSize - AppPrefs.minFontSize) / 2).round(),
              value: _fontSize,
              onChanged: _setFontSize,
            ),
            Text(
              'بِسۡمِ ٱللَّهِ ٱلرَّحۡمَٰنِ ٱلرَّحِيمِ',
              textAlign: TextAlign.center,
              style: AppTextStyles.dhikr.copyWith(fontSize: _fontSize.sp),
            ),
            SizedBox(height: 20.h),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.gold,
                side: const BorderSide(color: AppColors.border),
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              onPressed: _resetAdhkar,
              child: Text('إعادة ضبط أذكار اليوم', style: AppTextStyles.rowLabel),
            ),
          ],
        ),
      ),
    );
  }
}
