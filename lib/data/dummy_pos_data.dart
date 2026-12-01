import '../models/pos_keuangan.dart';

/// Data dummy pos keuangan — angka persis sama dengan design-plan.md §5.
/// Tidak ada API/database; brief mengizinkan data dummy statis.
final List<PosKeuangan> dummyPosList = [
  const PosKeuangan(
    id: 'jajan',
    nama: 'Jajan & Nongkrong',
    iconAsset: 'assets/icons/jajan.png',
    budget: 500000,
    terpakai: 320000,
    transaksi: [
      TransaksiDummy(tanggal: '18 Nov', keterangan: 'Kopi & ngemil kampus', nominal: 45000),
      TransaksiDummy(tanggal: '15 Nov', keterangan: 'Makan siang bareng temen', nominal: 60000),
      TransaksiDummy(tanggal: '11 Nov', keterangan: 'Jajan sore', nominal: 25000),
    ],
  ),
  const PosKeuangan(
    id: 'transport',
    nama: 'Transportasi',
    iconAsset: 'assets/icons/transportasi.png',
    budget: 300000,
    terpakai: 275000,
    transaksi: [
      TransaksiDummy(tanggal: '20 Nov', keterangan: 'Ongkos ojol ke kampus', nominal: 18000),
      TransaksiDummy(tanggal: '17 Nov', keterangan: 'Isi e-toll / bensin', nominal: 100000),
      TransaksiDummy(tanggal: '09 Nov', keterangan: 'Ongkos pulang kampung', nominal: 85000),
    ],
  ),
  const PosKeuangan(
    id: 'kos',
    nama: 'Tagihan Kos & Listrik',
    iconAsset: 'assets/icons/kos.png',
    budget: 800000,
    terpakai: 860000,
    transaksi: [
      TransaksiDummy(tanggal: '05 Nov', keterangan: 'Sewa kos bulanan', nominal: 750000),
      TransaksiDummy(tanggal: '06 Nov', keterangan: 'Token listrik', nominal: 110000),
    ],
  ),
  const PosKeuangan(
    id: 'hiburan',
    nama: 'Hiburan & Langganan',
    iconAsset: 'assets/icons/hiburan.png',
    budget: 150000,
    terpakai: 40000,
    transaksi: [
      TransaksiDummy(tanggal: '01 Nov', keterangan: 'Langganan streaming musik', nominal: 25000),
      TransaksiDummy(tanggal: '01 Nov', keterangan: 'Langganan streaming video', nominal: 15000),
    ],
  ),
  const PosKeuangan(
    id: 'darurat',
    nama: 'Dana Darurat',
    iconAsset: 'assets/icons/darurat.png',
    budget: 400000,
    terpakai: 400000,
    transaksi: [
      TransaksiDummy(tanggal: '02 Nov', keterangan: 'Dipindah penuh ke pos darurat', nominal: 400000),
    ],
  ),
];
