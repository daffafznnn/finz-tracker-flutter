enum PosStatus { aman, mendekatiLimit, lewatBatas }

/// Menghitung status pos keuangan berdasarkan persentase budget terpakai.
/// <80%: aman, 80%-100% inklusif: mendekatiLimit, >100%: lewatBatas.
PosStatus hitungStatus(int budget, int terpakai) {
  final pct = terpakai / budget;
  if (pct > 1) return PosStatus.lewatBatas;
  if (pct >= 0.8) return PosStatus.mendekatiLimit;
  return PosStatus.aman;
}
