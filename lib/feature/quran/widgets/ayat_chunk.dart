import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/theme/colors/app_colors.dart';
import 'package:quran_proj/core/theme/style/text_style.dart';
import 'package:quran_proj/core/utils/arabic_numbers.dart';

/// مجموعة آيات متصلة زي المصحف، وكل آية ممكن تدوس عليها.
class AyatChunk extends StatefulWidget {
  const AyatChunk({
    super.key,
    required this.verses,
    required this.firstAyah,
    required this.fontSize,
    required this.selectedAyah,
    required this.onTapAyah,
  });

  final List<String> verses;
  final int firstAyah;
  final double fontSize;
  final int? selectedAyah;
  final ValueChanged<int> onTapAyah;

  @override
  State<AyatChunk> createState() => _AyatChunkState();
}

class _AyatChunkState extends State<AyatChunk> {
  final Map<int, TapGestureRecognizer> _recognizers = {};

  TapGestureRecognizer _recognizerFor(int ayah) => _recognizers.putIfAbsent(
        ayah,
        () => TapGestureRecognizer()..onTap = () => widget.onTapAyah(ayah),
      );

  @override
  void dispose() {
    for (final recognizer in _recognizers.values) {
      recognizer.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          for (var i = 0; i < widget.verses.length; i++) ...[
            TextSpan(
              text: widget.verses[i],
              recognizer: _recognizerFor(widget.firstAyah + i),
              style: widget.firstAyah + i == widget.selectedAyah
                  ? TextStyle(backgroundColor: AppColors.gold.withValues(alpha: 0.14))
                  : null,
            ),
            TextSpan(
              text: ' ﴿${toArabicDigits(widget.firstAyah + i)}﴾ ',
              recognizer: _recognizerFor(widget.firstAyah + i),
              style: const TextStyle(color: AppColors.gold),
            ),
          ],
        ],
      ),
      textAlign: TextAlign.justify,
      style: AppTextStyles.dhikr.copyWith(fontSize: widget.fontSize.sp, height: 2),
    );
  }
}
