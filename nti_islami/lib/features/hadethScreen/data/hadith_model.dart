import 'package:flutter/services.dart';

class HadithModel {
  final int number;
  final String title;
  final String content;

  const HadithModel({
    required this.number,
    required this.title,
    required this.content,
  });

  bool matchesQuery(String rawQuery) {
    final query = rawQuery.trim();
    if (query.isEmpty) return true;

    if (number.toString() == query ||
        'hadith $number'.contains(query.toLowerCase())) {
      return true;
    }

    final normalizedQuery = _normalizeArabic(query);
    if (normalizedQuery.isEmpty) return true;

    return _normalizeArabic(title).contains(normalizedQuery) ||
        _normalizeArabic(content).contains(normalizedQuery);
  }

  static String _normalizeArabic(String input) {
    return input
        .replaceAll('\uFEFF', '')
        .replaceAll(RegExp(r'[\u0617-\u061A\u064B-\u0652\u0670]'), '')
        .replaceAll(RegExp(r'[إأآٱ]'), 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .replaceAll('ؤ', 'و')
        .replaceAll('ئ', 'ي')
        .replaceAll('ـ', '')
        .replaceAll(RegExp(r'\s+'), '')
        .toLowerCase();
  }

  static Future<List<HadithModel>> loadAllHadiths() async {
    final List<HadithModel> hadiths = [];

    for (int i = 1; i <= 50; i++) {
      final raw = await rootBundle.loadString('assets/files/h$i.txt');
      final cleaned = raw.replaceAll('\uFEFF', '').trim();
      final lines = cleaned.split('\n');
      if (lines.isEmpty) continue;

      final title = lines.first.trim();
      final body = lines
          .skip(1)
          .map((line) => line.trim())
          .where((line) => line.isNotEmpty)
          .join('\n');

      hadiths.add(
        HadithModel(
          number: i,
          title: title,
          content: body,
        ),
      );
    }

    return hadiths;
  }
}
