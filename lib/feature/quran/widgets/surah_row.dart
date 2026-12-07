import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/theme/colors/app_colors.dart';
import 'package:quran_proj/core/theme/style/text_style.dart';
import 'package:quran_proj/core/utils/arabic_numbers.dart';
import 'package:quran_proj/feature/quran/data/surah_info.dart';

class SurahRow extends StatelessWidget {
  const SurahRow({super.key, required this.surah, required this.onTap});

  final SurahInfo surah;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 12.h),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.border)),
        ),
        child: Row(
          children: [
            Container(
              width: 36.r,
              height: 36.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.gold, width: 1.5),
              ),
              child: Text(
                toArabicDigits(surah.number),
                style: AppTextStyles.sectionTitle.copyWith(fontSize: 13.sp),
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(surah.name, style: AppTextStyles.rowLabel),
                  SizedBox(height: 2.h),
                  Text(
                    '${surah.place} · ${ayahCountLabel(surah.ayahCount)}',
                    style: AppTextStyles.small,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}