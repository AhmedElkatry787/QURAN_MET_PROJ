import 'package:flutter/material.dart';
import 'package:quran_proj/core/theme/style/text_style.dart';
import 'package:quran_proj/core/widgets/surface_card.dart';

class DhikrOfDayCard extends StatelessWidget {
  const DhikrOfDayCard({super.key});

  static const _adhkar = [
    'سُبْحَانَ اللهِ وَبِحَمْدِهِ، سُبْحَانَ اللهِ العَظِيمِ',
    'لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللهِ',
    'سُبْحَانَ اللهِ، وَالْحَمْدُ لِلهِ، وَلَا إِلَٰهَ إِلَّا اللهُ، وَاللهُ أَكْبَرُ',
    'لَا إِلَٰهَ إِلَّا أَنْتَ سُبْحَانَكَ إِنِّي كُنْتُ مِنَ الظَّالِمِينَ',
    'اللَّهُمَّ صَلِّ وَسَلِّمْ عَلَىٰ نَبِيِّنَا مُحَمَّدٍ',
    'أَسْتَغْفِرُ اللهَ الْعَظِيمَ وَأَتُوبُ إِلَيْهِ',
    'حَسْبُنَا اللهُ وَنِعْمَ الْوَكِيلُ',
  ];

  String get _today {
    final now = DateTime.now();
    final dayOfYear = now.difference(DateTime(now.year)).inDays;
    return _adhkar[dayOfYear % _adhkar.length];
  }

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: Text(
        _today,
        textAlign: TextAlign.center,
        style: AppTextStyles.dhikr,
      ),
    );
  }
}
