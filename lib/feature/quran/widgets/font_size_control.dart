import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/theme/colors/app_colors.dart';
import 'package:quran_proj/core/theme/style/text_style.dart';

class FontSizeControl extends StatelessWidget {
  const FontSizeControl({
    super.key,
    required this.onIncrease,
    required this.onDecrease,
  });

  final VoidCallback? onIncrease;
  final VoidCallback? onDecrease;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _SizeButton(label: '−', filled: false, onTap: onDecrease),
        SizedBox(width: 14.w),
        Text('حجم الخط', style: AppTextStyles.caption),
        SizedBox(width: 14.w),
        _SizeButton(label: '+', filled: true, onTap: onIncrease),
      ],
    );
  }
}

class _SizeButton extends StatelessWidget {
  const _SizeButton({
    required this.label,
    required this.filled,
    required this.onTap,
  });

  final String label;
  final bool filled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onTap == null ? 0.4 : 1,
      child: Material(
        color: filled ? AppColors.gold : AppColors.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: filled
              ? BorderSide.none
              : const BorderSide(color: AppColors.border),
        ),
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            width: 42.r,
            height: 42.r,
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: 'Tajawal',
                  fontWeight: FontWeight.w700,
                  fontSize: 22.sp,
                  color: filled ? AppColors.background : AppColors.gold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}