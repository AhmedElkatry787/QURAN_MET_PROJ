import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/storage/app_prefs.dart';
import 'package:quran_proj/core/theme/colors/app_colors.dart';
import 'package:quran_proj/core/theme/style/text_style.dart';
import 'package:quran_proj/core/utils/arabic_numbers.dart';
import 'package:quran_proj/core/widgets/app_chip.dart';
import 'package:quran_proj/core/widgets/surface_card.dart';
import 'package:quran_proj/feature/tasbeeh/widgets/tasbeeh_counter.dart';

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  static const _phrases = ['سبحان الله', 'الحمد لله', 'الله أكبر'];
  static const _target = 33;

  int _selected = AppPrefs.tasbeehIndex.clamp(0, _phrases.length - 1);
  final List<int> _counts = AppPrefs.tasbeehCounts(_phrases.length);

  void _select(int index) {
    setState(() => _selected = index);
    AppPrefs.setTasbeehIndex(index);
  }

  void _increment() {
    var count = _counts[_selected] + 1;
    if (count > _target) count = 1;
    final completed = count == _target;

    if (completed) {
      HapticFeedback.heavyImpact();
    } else {
      HapticFeedback.lightImpact();
    }

    setState(() => _counts[_selected] = count);
    AppPrefs.setTasbeehCounts(_counts);
    AppPrefs.setTasbeehToday(AppPrefs.tasbeehToday + 1);
  }

  void _reset() {
    setState(() => _counts[_selected] = 0);
    AppPrefs.setTasbeehCounts(_counts);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 24.h),
      children: [
        Row(
          children: [
            Expanded(child: Text('السبحة', style: AppTextStyles.pageTitle)),
            IconBoxButton(
              onTap: _reset,
              child: Icon(Icons.refresh_rounded, size: 22.r, color: AppColors.gold),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        ChipsRow(labels: _phrases, selected: _selected, onSelected: _select),
        SizedBox(height: 46.h),
        Center(
          child: TasbeehCounter(
            count: _counts[_selected],
            target: _target,
            onTap: _increment,
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          'اضغط على الدائرة للتسبيح',
          textAlign: TextAlign.center,
          style: AppTextStyles.caption,
        ),
        SizedBox(height: 26.h),
        SurfaceCard(
          radius: 14.r,
          padding: EdgeInsets.symmetric(horizontal: 19.w, vertical: 15.h),
          child: Row(
            children: [
              Text('مجموع اليوم', style: AppTextStyles.body),
              const Spacer(),
              Text(
                toArabicDigits(AppPrefs.tasbeehToday),
                style: AppTextStyles.sectionTitle.copyWith(fontSize: 15.sp),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
