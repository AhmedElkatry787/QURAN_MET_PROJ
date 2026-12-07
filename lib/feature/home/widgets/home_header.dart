import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/theme/style/text_style.dart';
import 'package:quran_proj/core/widgets/app_icon.dart';
import 'package:quran_proj/core/widgets/surface_card.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.onSettings});

  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('السلام عليكم', style: AppTextStyles.body),
              Text('القرآن الكريم', style: AppTextStyles.pageTitle),
            ],
          ),
        ),
        IconBoxButton(
          onTap: onSettings,
          child: AppIcon(AppIcons.settings, size: 22.r),
        ),
      ],
    );
  }
}
