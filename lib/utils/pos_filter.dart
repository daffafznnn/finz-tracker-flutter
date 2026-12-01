import '../models/pos_keuangan.dart';

/// Memfilter pos keuangan berdasarkan nama, case-insensitive, partial match.
/// Query kosong mengembalikan seluruh list apa adanya.
List<PosKeuangan> filterPos(List<PosKeuangan> source, String query) {
  final trimmed = query.trim().toLowerCase();
  if (trimmed.isEmpty) return source;
  return source.where((pos) => pos.nama.toLowerCase().contains(trimmed)).toList();
}
