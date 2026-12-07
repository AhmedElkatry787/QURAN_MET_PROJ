import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/theme/colors/app_colors.dart';
import 'package:quran_proj/core/theme/style/text_style.dart';
import 'package:quran_proj/core/utils/arabic_numbers.dart';
import 'package:quran_proj/core/widgets/surface_card.dart';
import 'package:quran_proj/feature/adhkar/data/adhkar_data.dart';

class DhikrCard extends StatelessWidget {
  const DhikrCard({
    super.key,
    required this.dhikr,
    required this.remaining,
    required this.onTap,
  });

  final Dhikr dhikr;
  final int remaining;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final done = remaining == 0;
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 250),
      opacity: done ? 0.45 : 1,
      child: SurfaceCard(
        onTap: done ? null : onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              dhikr.text,
              style: AppTextStyles.dhikr.copyWith(fontSize: 20.sp, height: 1.8),
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Text(
                  done ? 'تم ✓' : 'التكرار ${toArabicDigits(dhikr.repeat)}',
                  style: AppTextStyles.small,
                ),
                const Spacer(),
                if (!done)
                  Container(
                    constraints: BoxConstraints(minWidth: 31.w),
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.gold,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      toArabicDigits(remaining),
                      style: AppTextStyles.button,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
