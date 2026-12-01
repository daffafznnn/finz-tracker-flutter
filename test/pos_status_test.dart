import 'package:flutter_test/flutter_test.dart';
import 'package:finz_tracker/utils/pos_status.dart';

void main() {
  test('79.9% -> aman, 80% tepat -> mendekatiLimit, 100% tepat -> mendekatiLimit, 101% -> lewatBatas', () {
    expect(hitungStatus(1000, 799), PosStatus.aman);
    expect(hitungStatus(1000, 800), PosStatus.mendekatiLimit);
    expect(hitungStatus(1000, 1000), PosStatus.mendekatiLimit);
    expect(hitungStatus(1000, 1010), PosStatus.lewatBatas);
  });
}
