# FinZ Tracker

Aplikasi Flutter single screen untuk UTS IF-024 Pemrograman Mobile II, Universitas Teknologi Bandung.

- Nama: Muhammad Daffa Fauzan
- NIM: 24552011140
- Kelas: TIF RM 24B

## Fitur

- Ringkasan total alokasi, total terpakai, dan sisa dana.
- Lima pos keuangan dengan indikator pemakaian dan status anggaran.
- Pencarian nama pos tanpa membedakan huruf besar dan kecil.
- Pesan ketika pencarian tidak menghasilkan pos.
- Buka/tutup riwayat transaksi secara inline; beberapa pos dapat dibuka bersamaan.

## Batas aplikasi

Seluruh nominal dan transaksi adalah data dummy lokal untuk periode November 2026. Riwayat merupakan contoh catatan, bukan rekonsiliasi lengkap total terpakai pada setiap pos. Aplikasi tidak menyediakan input transaksi, penyimpanan permanen, API, database, atau navigasi antarhalaman. Status dihitung untuk anggaran positif pada dataset bawaan: di bawah 80% Aman, 80% sampai 100% Mendekati Limit, dan di atas 100% Lewat Batas.

State dikelola dengan StatefulWidget dan setState tanpa library state management tambahan. Target pengerjaan adalah Android emulator.

## Menjalankan

Siapkan Flutter dengan Dart yang memenuhi `sdk: ^3.13.7`, Android SDK, dan emulator Android.

```sh
flutter pub get
flutter devices
flutter run -d <device-id>
```

## Pengujian

```sh
flutter analyze --no-pub
flutter test --no-pub
```

Verifikasi sebelum publikasi: analyzer tidak menemukan issue dan 11 test lulus. Test mencakup format rupiah, batas status anggaran, filter, render daftar, empty state, dan interaksi expand bersama pencarian. Hasil tersebut bukan klaim pengujian semua perangkat atau ukuran layar.

## Struktur source

- `lib/main.dart`: layar utama dan state interaksi.
- `lib/models/`: model pos keuangan dan transaksi.
- `lib/data/`: dataset dummy.
- `lib/utils/`: filter, status, dan formatter rupiah.
- `lib/widgets/`: komponen tampilan.
- `assets/icons/`: ikon kategori lokal.
- `test/`: unit test dan widget test.

Widget yang digunakan meliputi Container, Row, Column, Stack, Expanded, ListView, Image, Card, dan Text. Expanded dan ListView dipilih dari alternatif widget pada brief.

## Video demo

[Video demo FinZ Tracker](https://drive.google.com/file/d/1HwRAGrMqYdzFGqruSf1wlDN6G4U5nn79/preview)

Dokumen laporan dan rekaman lokal disimpan di luar source repository. Akses berbagi video dikelola pemilik Google Drive.
