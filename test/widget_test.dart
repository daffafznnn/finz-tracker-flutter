// Smoke test dasar: pastikan dashboard FinZ Tracker ter-render tanpa error.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:finz_tracker/main.dart';
import 'package:finz_tracker/data/dummy_pos_data.dart';

void main() {
  testWidgets('dashboard menampilkan judul dan kartu saldo', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('FinZ Tracker'), findsOneWidget);
    expect(find.text('Sisa Alokasi Keseluruhan'), findsOneWidget);
    expect(find.text('Pos Keuangan'), findsOneWidget);
  });

  testWidgets('semua 5 pos dummy ter-render lewat ListView tanpa exception', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    for (final pos in dummyPosList) {
      expect(find.text(pos.nama), findsOneWidget);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('mengetik di search field memfilter daftar pos', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.enterText(find.byType(TextField), 'transportasi');
    await tester.pump();
    expect(find.text('Transportasi'), findsOneWidget);
    expect(find.text('Jajan & Nongkrong'), findsNothing);
  });

  testWidgets('search tanpa hasil menampilkan empty state', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.enterText(find.byType(TextField), 'zzz-tidak-ada');
    await tester.pump();
    expect(find.textContaining('tidak ditemukan'), findsOneWidget);
  });

  testWidgets('expand satu pos tidak mempengaruhi pos lain', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Jajan & Nongkrong'));
    await tester.pump();
    expect(find.text('Kopi & ngemil kampus'), findsOneWidget);
    expect(find.text('Isi e-toll / bensin'), findsNothing);

    await tester.ensureVisible(find.text('Transportasi'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Transportasi'));
    await tester.pump();
    expect(find.text('Kopi & ngemil kampus'), findsOneWidget);
    expect(find.text('Isi e-toll / bensin'), findsOneWidget);
  });

  testWidgets('search menyembunyikan pos yang sedang expanded tanpa error', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Jajan & Nongkrong'));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'transportasi');
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('Jajan & Nongkrong'), findsNothing);
  });
}
