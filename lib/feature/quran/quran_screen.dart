import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/routes/app_routes_name.dart';
import 'package:quran_proj/core/theme/style/text_style.dart';
import 'package:quran_proj/core/utils/arabic_numbers.dart';
import 'package:quran_proj/feature/quran/data/surah_info.dart';
import 'package:quran_proj/feature/quran/data/surah_details_args.dart';
import 'package:quran_proj/feature/quran/widgets/search_box.dart';
import 'package:quran_proj/feature/quran/widgets/surah_row.dart';

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  String _query = '';

  List<SurahInfo> get _filtered {
    final q = normalizeArabic(toWesternDigits(_query));
    if (q.isEmpty) return surahs;
    return surahs
        .where((s) => '${s.number}' == q || normalizeArabic(s.name).contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final list = _filtered;
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('القرآن الكريم', style: AppTextStyles.pageTitle),
          SizedBox(height: 12.h),
          SearchBox(onChanged: (v) => setState(() => _query = v)),
          SizedBox(height: 12.h),
          Expanded(
            child: list.isEmpty
                ? Padding(
              padding: EdgeInsets.only(top: 40.h),
              child: Text(
                'لا توجد سورة بهذا الاسم',
                textAlign: TextAlign.center,
                style: AppTextStyles.body,
              ),
            )
                : ListView.builder(
              keyboardDismissBehavior:
              ScrollViewKeyboardDismissBehavior.onDrag,
              itemCount: list.length,
              itemBuilder: (context, i) => SurahRow(
                surah: list[i],
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutesName.surahDetails,
                  arguments: SurahDetailsArgs(surah: list[i]),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}