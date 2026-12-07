import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/theme/colors/app_colors.dart';
import 'package:quran_proj/core/theme/style/text_style.dart';
import 'package:quran_proj/core/widgets/app_icon.dart';
import 'package:quran_proj/core/widgets/surface_card.dart';

class LastReadCard extends StatelessWidget {
  const LastReadCard({
    super.key,
    required this.onTap,
    required this.surahName,
    required this.ayah,
    required this.hasLastRead,
  });

  final VoidCallback onTap;
  final String surahName;
  final String ayah;
  final bool hasLastRead;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: EdgeInsets.all(20.r),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIcon(AppIcons.bookmark, size: 16.r),
              SizedBox(width: 6.w),
              Text(
                hasLastRead ? 'آخر قراءة' : 'ابدأ القراءة',
                style: AppTextStyles.caption,
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text('سورة $surahName', style: AppTextStyles.cardTitle),
          SizedBox(height: 4.h),
          Text('الآية $ayah', style: AppTextStyles.caption),
          SizedBox(height: 12.h),
          Material(
            color: AppColors.gold,
            borderRadius: BorderRadius.circular(12.r),
            child: InkWell(
              borderRadius: BorderRadius.circular(12.r),
              onTap: onTap,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 9.h),
                child: Text(
                  hasLastRead ? 'متابعة' : 'ابدأ',
                  style: AppTextStyles.button,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
