import 'dart:convert';

import 'package:flutter/services.dart';

class AzkarItem {
  final String category;
  final String content;
  final String description;
  final int count;

  const AzkarItem({
    required this.category,
    required this.content,
    required this.description,
    required this.count,
  });

  factory AzkarItem.fromJson(Map<String, dynamic> json) {
    final rawCount = json['count']?.toString().trim() ?? '1';
    final parsedCount = int.tryParse(rawCount) ?? 1;
    return AzkarItem(
      category: json['category']?.toString().trim() ?? '',
      content: json['content']?.toString().trim() ?? '',
      description: json['description']?.toString().trim() ?? '',
      count: parsedCount <= 0 ? 1 : parsedCount,
    );
  }
}

class AzkarCategory {
  final String jsonKey;
  final String englishTitle;
  final String arabicTitle;
  final String imagePath;

  const AzkarCategory({
    required this.jsonKey,
    required this.englishTitle,
    required this.arabicTitle,
    required this.imagePath,
  });

  static const List<AzkarCategory> categories = [
    AzkarCategory(
      jsonKey: 'أذكار المساء',
      englishTitle: 'Evening Azkar',
      arabicTitle: 'أذكار المساء',
      imagePath: 'assets/images/Ill_three_img.png',
    ),
    AzkarCategory(
      jsonKey: 'أذكار الصباح',
      englishTitle: 'Morning Azkar',
      arabicTitle: 'أذكار الصباح',
      imagePath: 'assets/images/Ill010_img.png',
    ),
    AzkarCategory(
      jsonKey: 'أذكار بعد السلام من الصلاة المفروضة',
      englishTitle: 'After Prayer',
      arabicTitle: 'أذكار بعد الصلاة',
      imagePath: 'assets/images/Ill_four_img.png',
    ),
    AzkarCategory(
      jsonKey: 'تسابيح',
      englishTitle: 'Tasabih',
      arabicTitle: 'تسابيح',
      imagePath: 'assets/images/Ill_five_img.png',
    ),
    AzkarCategory(
      jsonKey: 'أذكار النوم',
      englishTitle: 'Sleeping Azkar',
      arabicTitle: 'أذكار النوم',
      imagePath: 'assets/images/Ill_six_img.png',
    ),
    AzkarCategory(
      jsonKey: 'أذكار الاستيقاظ',
      englishTitle: 'Waking Azkar',
      arabicTitle: 'أذكار الاستيقاظ',
      imagePath: 'assets/images/Ill_seven_img.png',
    ),
    AzkarCategory(
      jsonKey: 'أدعية قرآنية',
      englishTitle: 'Quranic Duas',
      arabicTitle: 'أدعية قرآنية',
      imagePath: 'assets/images/Ill_8_img.png',
    ),
    AzkarCategory(
      jsonKey: 'أدعية الأنبياء',
      englishTitle: 'Prophets Duas',
      arabicTitle: 'أدعية الأنبياء',
      imagePath: 'assets/images/Ill014_img.png',
    ),
  ];

  Future<List<AzkarItem>> loadItems() async {
    final raw = await rootBundle.loadString('assets/files/azkar.json');
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final rawList = decoded[jsonKey];
    if (rawList is! List) return [];

    final List<AzkarItem> result = [];
    void flatten(dynamic node) {
      if (node is List) {
        for (final child in node) {
          flatten(child);
        }
      } else if (node is Map<String, dynamic>) {
        final item = AzkarItem.fromJson(node);
        if (item.content.isNotEmpty) {
          result.add(item);
        }
      } else if (node is Map) {
        final item = AzkarItem.fromJson(Map<String, dynamic>.from(node));
        if (item.content.isNotEmpty) {
          result.add(item);
        }
      }
    }

    flatten(rawList);
    return result;
  }
}
