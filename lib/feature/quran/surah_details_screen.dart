import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quran_proj/core/storage/app_prefs.dart';
import 'package:quran_proj/core/theme/colors/app_colors.dart';
import 'package:quran_proj/core/theme/style/text_style.dart';
import 'package:quran_proj/core/utils/arabic_numbers.dart';
import 'package:quran_proj/core/widgets/app_icon.dart';
import 'package:quran_proj/core/widgets/surface_card.dart';
import 'package:quran_proj/feature/quran/data/surah_info.dart';
import 'package:quran_proj/feature/quran/widgets/ayat_chunk.dart';
import 'package:quran_proj/feature/quran/widgets/font_size_control.dart';

class SurahDetailsScreen extends StatefulWidget {
  const SurahDetailsScreen({super.key, required this.surah, this.initialAyah = 1});

  final SurahInfo surah;
  final int initialAyah;

  @override
  State<SurahDetailsScreen> createState() => _SurahDetailsScreenState();
}

class _SurahDetailsScreenState extends State<SurahDetailsScreen> {
  static const _basmala = 'بِسۡمِ ٱللَّهِ ٱلرَّحۡمَٰنِ ٱلرَّحِيمِ';

  /// الآيات بتتقسم مجموعات من ١٠، عشان نقدر ننزل لآية معيّنة.
  static const _chunkSize = 10;

  List<String> _verses = [];
  List<GlobalKey> _chunkKeys = [];
  bool _loading = true;
  double _fontSize = AppPrefs.fontSize;

  late int _selectedAyah = widget.initialAyah;

  /// التظليل بيظهر لما تدوس على آية، أو لما تكمّل من آية بعد الأولى.
  late bool _highlight = widget.initialAyah > 1;

  bool get _hasBasmala => widget.surah.number != 1 && widget.surah.number != 9;

  @override
  void initState() {
    super.initState();
    _loadVerses();
  }

  Future<void> _loadVerses() async {
    final content = await rootBundle.loadString(widget.surah.filePath);
    final verses = content
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    if (!mounted) return;
    setState(() {
      _verses = verses;
      _chunkKeys = List.generate(
        (verses.length / _chunkSize).ceil(),
        (_) => GlobalKey(),
      );
      _selectedAyah = _selectedAyah.clamp(1, verses.length);
      _loading = false;
    });

    AppPrefs.saveLastRead(widget.surah.number, _selectedAyah);
    if (_selectedAyah > 1) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToAyah(_selectedAyah));
    }
  }

  void _scrollToAyah(int ayah) {
    final chunkContext = _chunkKeys[(ayah - 1) ~/ _chunkSize].currentContext;
    if (chunkContext == null) return;
    Scrollable.ensureVisible(
      chunkContext,
      duration: const Duration(milliseconds: 400),
      alignment: 0.1,
    );
  }

  void _selectAyah(int ayah) {
    setState(() {
      _selectedAyah = ayah;
      _highlight = true;
    });
    AppPrefs.saveLastRead(widget.surah.number, ayah);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Text('تم حفظ الآية ${toArabicDigits(ayah)} كآخر قراءة'),
        ),
      );
  }

  void _setFontSize(double value) {
    setState(() => _fontSize = value);
    AppPrefs.setFontSize(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 0),
              child: Row(
                children: [
                  IconBoxButton(
                    onTap: () {
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      Navigator.pop(context);
                    },
                    child: Transform.flip(
                      flipX: true,
                      child: AppIcon(
                        AppIcons.chevLeft,
                        size: 22.r,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      widget.surah.name,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.rowLabel,
                    ),
                  ),
                  IconBoxButton(
                    onTap: () => _selectAyah(_selectedAyah),
                    child: AppIcon(AppIcons.bookmark, size: 22.r),
                  ),
                ],
              ),
            ),
            Expanded(
              child: _loading
                  ? const Center(
                      child: CircularProgressIndicator(color: AppColors.gold),
                    )
                  : SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 32.h),
                      child: Column(
                        children: [
                          Text(
                            'سورة ${widget.surah.name}',
                            style: AppTextStyles.pageTitle.copyWith(fontSize: 32.sp),
                          ),
                          Text(
                            '${widget.surah.place} · ${ayahCountLabel(widget.surah.ayahCount)}',
                            style: AppTextStyles.small,
                          ),
                          SizedBox(height: 18.h),
                          Container(height: 1, color: AppColors.border),
                          SizedBox(height: 18.h),
                          if (_hasBasmala) ...[
                            Text(
                              _basmala,
                              textAlign: TextAlign.center,
                              style: AppTextStyles.dhikr.copyWith(
                                fontSize: _fontSize.sp,
                                color: AppColors.gold,
                              ),
                            ),
                            SizedBox(height: 12.h),
                          ],
                          for (var c = 0; c < _chunkKeys.length; c++)
                            SizedBox(
                              width: double.infinity,
                              child: AyatChunk(
                                key: _chunkKeys[c],
                                verses: _verses.sublist(
                                  c * _chunkSize,
                                  ((c + 1) * _chunkSize).clamp(0, _verses.length),
                                ),
                                firstAyah: c * _chunkSize + 1,
                                fontSize: _fontSize,
                                selectedAyah: _highlight ? _selectedAyah : null,
                                onTapAyah: _selectAyah,
                              ),
                            ),
                        ],
                      ),
                    ),
            ),
            if (!_loading)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                child: FontSizeControl(
                  onIncrease: _fontSize < AppPrefs.maxFontSize
                      ? () => _setFontSize(_fontSize + 2)
                      : null,
                  onDecrease: _fontSize > AppPrefs.minFontSize
                      ? () => _setFontSize(_fontSize - 2)
                      : null,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
