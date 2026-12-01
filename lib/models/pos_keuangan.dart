/// Satu baris transaksi dummy di dalam riwayat sebuah pos keuangan.
class TransaksiDummy {
  final String tanggal;
  final String keterangan;
  final int nominal;

  const TransaksiDummy({
    required this.tanggal,
    required this.keterangan,
    required this.nominal,
  });
}

/// Satu pos alokasi dana (envelope budgeting), konsep diwarisi dari FinZ Tracker (Mobile 1).
class PosKeuangan {
  final String id;
  final String nama;
  final String iconAsset;
  final int budget;
  final int terpakai;
  final List<TransaksiDummy> transaksi;

  const PosKeuangan({
    required this.id,
    required this.nama,
    required this.iconAsset,
    required this.budget,
    required this.terpakai,
    required this.transaksi,
  });

  int get sisa => budget - terpakai;
}
