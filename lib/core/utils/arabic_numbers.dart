const _digits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

String toArabicDigits(int number) {
  return number
      .toString()
      .split('')
      .map((c) => _digits[int.parse(c)])
      .join();
}

String toWesternDigits(String input) {
  var out = input;
  for (var i = 0; i < _digits.length; i++) {
    out = out.replaceAll(_digits[i], '$i');
  }
  return out;
}

String ayahCountLabel(int count) {
  final word = (count % 100 >= 3 && count % 100 <= 10) ? 'آيات' : 'آية';
  return '${toArabicDigits(count)} $word';
}

String normalizeArabic(String input) {
  return input
      .replaceAll(RegExp(r'[\u064B-\u065F\u0670\u06D6-\u06ED]'), '')
      .replaceAll(RegExp('[أإآٱ]'), 'ا')
      .replaceAll('ة', 'ه')
      .replaceAll('ى', 'ي')
      .trim();
}