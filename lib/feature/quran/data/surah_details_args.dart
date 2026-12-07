import 'package:quran_proj/feature/quran/data/surah_info.dart';

/// اللي بيتبعت لشاشة القراءة: السورة، والآية اللي تبدأ عندها.
class SurahDetailsArgs {
  const SurahDetailsArgs({required this.surah, this.ayah = 1});

  final SurahInfo surah;
  final int ayah;
}
