import 'package:flutter_test/flutter_test.dart';
import 'package:finz_tracker/utils/currency_formatter.dart';

void main() {
  test('format rupiah positif dan negatif', () {
    expect(formatRupiah(255000), 'Rp255.000');
    expect(formatRupiah(-60000), '-Rp60.000');
  });
}
