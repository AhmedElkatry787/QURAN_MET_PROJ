import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_proj/core/storage/app_prefs.dart';
import 'package:quran_proj/core/utils/arabic_numbers.dart';
import 'package:quran_proj/feature/quran/data/surah_info.dart';
import 'package:quran_proj/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('arabic numbers and labels', () {
    expect(toArabicDigits(286), '٢٨٦');
    expect(toWesternDigits('١٨'), '18');
    expect(ayahCountLabel(7), '٧ آيات');
    expect(ayahCountLabel(103), '١٠٣ آيات');
    expect(ayahCountLabel(286), '٢٨٦ آية');
    expect(normalizeArabic('الأنعام'), 'الانعام');
  });

  test('surah list matches the quran files', () async {
    expect(surahs.length, 114);
    expect(surahs.fold<int>(0, (sum, s) => sum + s.ayahCount), 6236);
    expect(surahs.where((s) => !s.isMakki).length, 28);
    for (final surah in surahs) {
      final content = await rootBundle.loadString(surah.filePath);
      final lines = content.split('\n').where((l) => l.trim().isNotEmpty);
      expect(lines.length, surah.ayahCount, reason: surah.name);
    }
  });

  testWidgets('splash opens home, then a surah opens from the list',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    await AppPrefs.init();

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('السلام عليكم'), findsOneWidget);
    expect(find.text('ابدأ القراءة'), findsOneWidget);

    await tester.tap(find.text('القرآن').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('الفاتحة'));
    await tester.pump();
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
    await tester.pumpAndSettle();
    expect(find.text('سورة الفاتحة'), findsOneWidget);
    expect(AppPrefs.lastRead.value?.surah, 1);
  });
}
