import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/routes/app_routes_name.dart';
import 'package:quran_proj/core/storage/app_prefs.dart';
import 'package:quran_proj/core/theme/style/text_style.dart';
import 'package:quran_proj/core/utils/arabic_numbers.dart';
import 'package:quran_proj/core/widgets/app_icon.dart';
import 'package:quran_proj/feature/home/widgets/dhikr_of_day_card.dart';
import 'package:quran_proj/feature/home/widgets/home_header.dart';
import 'package:quran_proj/feature/home/widgets/last_read_card.dart';
import 'package:quran_proj/feature/home/widgets/section_row.dart';
import 'package:quran_proj/feature/main/main_screen.dart';
import 'package:quran_proj/feature/quran/data/surah_details_args.dart';
import 'package:quran_proj/feature/quran/data/surah_info.dart';
import 'package:quran_proj/feature/settings/settings_sheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenTab});

  final ValueChanged<int> onOpenTab;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 24.h),
      children: [
        HomeHeader(onSettings: () => showSettingsSheet(context)),
        SizedBox(height: 14.h),
        ValueListenableBuilder<LastRead?>(
          valueListenable: AppPrefs.lastRead,
          builder: (context, lastRead, _) {
            final surah = surahs[(lastRead?.surah ?? 1) - 1];
            final ayah = lastRead?.ayah ?? 1;
            return LastReadCard(
              surahName: surah.name,
              ayah: toArabicDigits(ayah),
              hasLastRead: lastRead != null,
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutesName.surahDetails,
                arguments: SurahDetailsArgs(surah: surah, ayah: ayah),
              ),
            );
          },
        ),
        SizedBox(height: 14.h),
        Text('الأقسام', style: AppTextStyles.sectionTitle),
        SizedBox(height: 14.h),
        SectionRow(
          icon: AppIcons.book,
          label: 'القرآن الكريم',
          onTap: () => onOpenTab(MainScreen.quran),
        ),
        SizedBox(height: 14.h),
        SectionRow(
          icon: AppIcons.hands,
          label: 'الأذكار',
          onTap: () => onOpenTab(MainScreen.adhkar),
        ),
        SizedBox(height: 14.h),
        SectionRow(
          icon: AppIcons.beads,
          label: 'السبحة',
          onTap: () => onOpenTab(MainScreen.tasbeeh),
        ),
        SizedBox(height: 14.h),
        Text('ذكر اليوم', style: AppTextStyles.sectionTitle),
        SizedBox(height: 14.h),
        const DhikrOfDayCard(),
      ],
    );
  }
}
