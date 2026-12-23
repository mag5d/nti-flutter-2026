import 'package:flutter/foundation.dart';

class RecentSurasNotifier extends ValueNotifier<List<int>> {
  RecentSurasNotifier._() : super([20, 0]);

  static final RecentSurasNotifier instance = RecentSurasNotifier._();

  static const int _maxRecent = 10;

  void addSura(int suraIndex) {
    final updated = List<int>.from(value)
      ..remove(suraIndex)
      ..insert(0, suraIndex);

    if (updated.length > _maxRecent) {
      updated.removeRange(_maxRecent, updated.length);
    }
    value = updated;
  }
}
