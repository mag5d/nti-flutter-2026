void main() {
  List<String> names = ['Alice', 'Bob', 'Charlie', 'Dina', 'Essam'];
  List<int> grades = [85, 92, 41, 74, 63];

  // 2) ليستتين ← Map
  Map<String, int> original = Map.fromIterables(names, grades);

  // 3) رأفة +5 بـ map() من غير ما نغيّر الأصلي (والحد الأقصى 100)
  Map<String, int> curved = original.map(
    (name, grade) => MapEntry(name, (grade + 5).clamp(0, 100)),
  );
  print('After bonus: $curved');

  // 4) التقدير بـ if / else if
  String gradeIf(int g) {
    if (g >= 85) {
      return 'Excellent';
    } else if (g >= 75) {
      return 'Very good';
    } else if (g >= 65) {
      return 'Good';
    } else if (g >= 50) {
      return 'Pass';
    } else {
      return 'Fail';
    }
  }

  print(curved.entries.map((e) => '${e.key}: ${gradeIf(e.value)}').join(' | '));

  

  // 6) Map ← List<MapEntry> ← ترتيب تنازلي ← أول 3
  List<MapEntry<String, int>> sorted = curved.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));

  String top3 = '';
  for (int i = 0; i < 3; i++) {
    top3 += '${i + 1}) ${sorted[i].key} ${sorted[i].value}  ';
  }
  print('Top 3: ${top3.trim()}');

  // 7) كشف التكريم: نسخة ونشيل منها الراسبين
  Map<String, int> honor = Map.of(curved);
  honor.removeWhere((name, grade) => grade < 50);
  print('Honor list: $honor');
}
