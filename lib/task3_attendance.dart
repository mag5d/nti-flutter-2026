void main() {
  List<String> scans = ['ali', 'mona', 'ali', 'omar', 'sara', 'mona', 'ghost'];
  List<String> registered = ['ali', 'mona', 'omar', 'sara', 'hassan'];

  // 2) حوّل الليستة لـ Set (التكرار بيتشال لوحده)
  Set<String> present = scans.toSet();
  print('Scans: ${scans.length} | Real attendance: ${present.length}');

  // 3) المزوّغ: اللي سكان وهو مش مسجل
  Set<String> notRegistered = present.difference(registered.toSet());
  print('Not registered: $notRegistered');

  // 4) الغايبين: المسجلين اللي مش في present
  List<String> absent =
      registered.where((name) => !present.contains(name)).toList();
  print('Absent: $absent');

  // 5) every / any
  bool allLong = present.every((name) => name.length > 2);
  print('All names longer than 2 letters? $allLong');

  bool anyS = present.any((name) => name.startsWith('s'));
  print("Anyone starts with 's'? $anyS");

  // بونص: نسبة الحضور
  int realPresent = registered.where((n) => present.contains(n)).length;
  double percentage = realPresent / registered.length * 100;
  print('Attendance rate: $percentage%');
}
