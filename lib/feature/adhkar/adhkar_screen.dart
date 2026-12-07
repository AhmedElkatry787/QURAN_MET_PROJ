import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/storage/app_prefs.dart';
import 'package:quran_proj/core/theme/style/text_style.dart';
import 'package:quran_proj/core/widgets/app_chip.dart';
import 'package:quran_proj/feature/adhkar/data/adhkar_data.dart';
import 'package:quran_proj/feature/adhkar/widgets/dhikr_card.dart';

class AdhkarScreen extends StatefulWidget {
  const AdhkarScreen({super.key});

  @override
  State<AdhkarScreen> createState() => _AdhkarScreenState();
}

class _AdhkarScreenState extends State<AdhkarScreen> {
  /// من الفجر لحد العصر أذكار الصباح، وبعدها أذكار المساء.
  AdhkarCategory _category =
      DateTime.now().hour < 15 ? AdhkarCategory.morning : AdhkarCategory.evening;

  @override
  void initState() {
    super.initState();
    AppPrefs.adhkarReset.addListener(_refresh);
  }

  @override
  void dispose() {
    AppPrefs.adhkarReset.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() => setState(() {});

  List<int> _remaining(List<Dhikr> list) =>
      AppPrefs.adhkarRemaining(_category.name, list.length) ??
      [for (final dhikr in list) dhikr.repeat];

  void _count(List<Dhikr> list, int index) {
    final remaining = _remaining(list);
    if (remaining[index] == 0) return;
    remaining[index]--;
    HapticFeedback.selectionClick();
    setState(() {});
    AppPrefs.setAdhkarRemaining(_category.name, remaining);
  }

  @override
  Widget build(BuildContext context) {
    final list = adhkar[_category]!;
    final remaining = _remaining(list);

    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('الأذكار', style: AppTextStyles.pageTitle),
          SizedBox(height: 12.h),
          ChipsRow(
            labels: [for (final c in AdhkarCategory.values) c.label],
            selected: _category.index,
            onSelected: (i) => setState(() => _category = AdhkarCategory.values[i]),
          ),
          SizedBox(height: 14.h),
          Expanded(
            child: ListView.separated(
              key: PageStorageKey(_category),
              padding: EdgeInsets.only(bottom: 20.h),
              itemCount: list.length,
              separatorBuilder: (_, _) => SizedBox(height: 12.h),
              itemBuilder: (context, i) => DhikrCard(
                dhikr: list[i],
                remaining: remaining[i],
                onTap: () => _count(list, i),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
