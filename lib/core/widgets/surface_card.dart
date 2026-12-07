import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/theme/colors/app_colors.dart';

class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    super.key,
    required this.child,
    this.padding,
    this.radius,
    this.onTap,
    this.width = double.infinity,
    this.height,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? radius;
  final VoidCallback? onTap;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Material(
        color: AppColors.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius ?? 16.r),
          side: const BorderSide(color: AppColors.border),
        ),
        child: InkWell(
          onTap: onTap,
          splashColor: AppColors.gold.withValues(alpha: 0.08),
          highlightColor: AppColors.gold.withValues(alpha: 0.04),
          child: Padding(
            padding: padding ?? EdgeInsets.all(18.r),
            child: child,
          ),
        ),
      ),
    );
  }
}

class IconBoxButton extends StatelessWidget {
  const IconBoxButton({super.key, required this.child, required this.onTap});

  final Widget child;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      width: 42.r,
      height: 42.r,
      radius: 12.r,
      padding: EdgeInsets.zero,
      onTap: onTap,
      child: Center(child: child),
    );
  }
}
