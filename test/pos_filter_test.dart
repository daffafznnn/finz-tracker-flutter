import 'package:flutter_test/flutter_test.dart';
import 'package:finz_tracker/utils/pos_filter.dart';
import 'package:finz_tracker/data/dummy_pos_data.dart';

void main() {
  test('filter case-insensitive dan partial match', () {
    final hasil = filterPos(dummyPosList, 'KOS');
    expect(hasil.length, 1);
    expect(hasil.first.nama, contains('Kos'));
  });

  test('query kosong mengembalikan semua pos', () {
    expect(filterPos(dummyPosList, ''), dummyPosList);
  });

  test('query tanpa match mengembalikan list kosong', () {
    expect(filterPos(dummyPosList, 'zzz-tidak-ada'), isEmpty);
  });
}
