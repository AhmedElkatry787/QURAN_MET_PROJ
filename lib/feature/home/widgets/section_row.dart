import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/theme/style/text_style.dart';
import 'package:quran_proj/core/widgets/app_icon.dart';
import 'package:quran_proj/core/widgets/surface_card.dart';

class SectionRow extends StatelessWidget {
  const SectionRow({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final String icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      onTap: onTap,
      child: Row(
        children: [
          AppIcon(icon, size: 22.r),
          SizedBox(width: 14.w),
          Expanded(child: Text(label, style: AppTextStyles.rowLabel)),
          SizedBox(width: 14.w),
          AppIcon(AppIcons.chevLeft, size: 18.r),
        ],
      ),
    );
  }
}
