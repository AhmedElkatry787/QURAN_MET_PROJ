import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LastRead {
  const LastRead(this.surah, this.ayah);

  final int surah;
  final int ayah;
}

abstract final class AppPrefs {
  static late SharedPreferences _prefs;

  static const minFontSize = 18.0;
  static const maxFontSize = 40.0;

  static const _fontSizeKey = 'quran_font_size';
  static const _lastSurahKey = 'last_read_surah';
  static const _lastAyahKey = 'last_read_ayah';
  static const _dayKey = 'saved_day';
  static const _tasbeehIndexKey = 'tasbeeh_index';
  static const _tasbeehCountsKey = 'tasbeeh_counts';
  static const _tasbeehTodayKey = 'tasbeeh_today_total';
  static const _adhkarPrefix = 'adhkar_';

  /// الرئيسية بتسمع للقيمة دي، فأول ما تتغير الكارت يتحدث لوحده.
  static final lastRead = ValueNotifier<LastRead?>(null);

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    final surah = _prefs.getInt(_lastSurahKey);
    if (surah != null) {
      lastRead.value = LastRead(surah, _prefs.getInt(_lastAyahKey) ?? 1);
    }
  }

  // ---------- حجم الخط ----------
  static double get fontSize => _prefs.getDouble(_fontSizeKey) ?? 24;

  static Future<void> setFontSize(double value) =>
      _prefs.setDouble(_fontSizeKey, value);

  // ---------- آخر قراءة ----------
  static Future<void> saveLastRead(int surah, int ayah) async {
    lastRead.value = LastRead(surah, ayah);
    await _prefs.setInt(_lastSurahKey, surah);
    await _prefs.setInt(_lastAyahKey, ayah);
  }

  // ---------- يوم جديد ----------
  static String get _today {
    final now = DateTime.now();
    return '${now.year}-${now.month}-${now.day}';
  }

  /// مجموع التسبيح وتقدّم الأذكار بيبدأوا من الأول كل يوم.
  static void _checkNewDay() {
    if (_prefs.getString(_dayKey) == _today) return;
    _prefs.setString(_dayKey, _today);
    _prefs.setInt(_tasbeehTodayKey, 0);
    _removeAdhkar();
  }

  static void _removeAdhkar() {
    for (final key in _prefs.getKeys().toList()) {
      if (key.startsWith(_adhkarPrefix)) _prefs.remove(key);
    }
  }

  // ---------- السبحة ----------
  static int get tasbeehIndex => _prefs.getInt(_tasbeehIndexKey) ?? 0;

  static Future<void> setTasbeehIndex(int index) =>
      _prefs.setInt(_tasbeehIndexKey, index);

  static List<int> tasbeehCounts(int length) {
    final saved = _prefs.getStringList(_tasbeehCountsKey);
    if (saved == null || saved.length != length) return List.filled(length, 0);
    return saved.map((e) => int.tryParse(e) ?? 0).toList();
  }

  static Future<void> setTasbeehCounts(List<int> counts) => _prefs.setStringList(
        _tasbeehCountsKey,
        counts.map((e) => '$e').toList(),
      );

  static int get tasbeehToday {
    _checkNewDay();
    return _prefs.getInt(_tasbeehTodayKey) ?? 0;
  }

  static Future<void> setTasbeehToday(int value) {
    _checkNewDay();
    return _prefs.setInt(_tasbeehTodayKey, value);
  }

  // ---------- الأذكار ----------
  /// العدد الباقي لكل ذكر في القسم، أو null لو لسه ماتعدّش حاجة النهارده.
  static List<int>? adhkarRemaining(String category, int length) {
    _checkNewDay();
    final saved = _prefs.getStringList('$_adhkarPrefix$category');
    if (saved == null || saved.length != length) return null;
    return saved.map((e) => int.tryParse(e) ?? 0).toList();
  }

  static Future<void> setAdhkarRemaining(String category, List<int> remaining) {
    _checkNewDay();
    return _prefs.setStringList(
      '$_adhkarPrefix$category',
      remaining.map((e) => '$e').toList(),
    );
  }

  /// شاشة الأذكار بتسمع للعدّاد ده، فلما الإعدادات تعمل reset تتحدث.
  static final adhkarReset = ValueNotifier<int>(0);

  static void resetAdhkar() {
    _removeAdhkar();
    adhkarReset.value++;
  }
}
