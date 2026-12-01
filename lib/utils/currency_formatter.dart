/// Format nominal rupiah dengan pemisah ribuan titik, contoh: 255000 -> "Rp255.000".
/// Nominal negatif diberi tanda minus di depan: -60000 -> "-Rp60.000".
String formatRupiah(int nominal) {
  final isNegative = nominal < 0;
  final absValue = nominal.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < absValue.length; i++) {
    final posFromEnd = absValue.length - i;
    buffer.write(absValue[i]);
    if (posFromEnd > 1 && posFromEnd % 3 == 1) {
      buffer.write('.');
    }
  }
  return '${isNegative ? '-' : ''}Rp$buffer';
}
