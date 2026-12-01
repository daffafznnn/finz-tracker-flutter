import 'package:flutter/material.dart';
import '../models/pos_keuangan.dart';
import '../utils/pos_status.dart';

const _accent = Color(0xFF0F766E);
const _accentSoft = Color(0xFFE4F3F1);
const _ok = Color(0xFF15803D);
const _okBg = Color(0xFFDCFCE7);
const _warn = Color(0xFFB45309);
const _warnBg = Color(0xFFFEF3C7);
const _bad = Color(0xFFB91C1C);
const _badBg = Color(0xFFFEE2E2);

String _statusLabel(PosStatus status) {
  switch (status) {
    case PosStatus.aman:
      return 'Aman';
    case PosStatus.mendekatiLimit:
      return 'Mendekati Limit';
    case PosStatus.lewatBatas:
      return 'Lewat Batas';
  }
}

Color _statusColor(PosStatus status) {
  switch (status) {
    case PosStatus.aman:
      return _ok;
    case PosStatus.mendekatiLimit:
      return _warn;
    case PosStatus.lewatBatas:
      return _bad;
  }
}

Color _statusBg(PosStatus status) {
  switch (status) {
    case PosStatus.aman:
      return _okBg;
    case PosStatus.mendekatiLimit:
      return _warnBg;
    case PosStatus.lewatBatas:
      return _badBg;
  }
}

String _formatRupiah(int nominal) {
  final isNegative = nominal < 0;
  final absValue = nominal.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < absValue.length; i++) {
    final posFromEnd = absValue.length - i;
    buffer.write(absValue[i]);
    if (posFromEnd > 1 && posFromEnd % 3 == 1) buffer.write('.');
  }
  return '${isNegative ? '-' : ''}Rp$buffer';
}

/// Kartu satu pos keuangan. Header selalu tampil; riwayat transaksi dummy
/// muncul inline (Column, bukan route baru) saat isExpanded == true.
class PosCard extends StatelessWidget {
  final PosKeuangan pos;
  final bool isExpanded;
  final VoidCallback? onToggle;

  const PosCard({
    super.key,
    required this.pos,
    this.isExpanded = false,
    this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final status = hitungStatus(pos.budget, pos.terpakai);
    final pct = (pos.terpakai / pos.budget).clamp(0.0, 1.0);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0xFFD9DEE0)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          InkWell(
            onTap: onToggle,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: _accentSoft,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Image.asset(pos.iconAsset, color: _accent),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pos.nama,
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Sisa ${_formatRupiah(pos.sisa)} dari ${_formatRupiah(pos.budget)}',
                          style: const TextStyle(fontSize: 12, color: Color(0xFF475569)),
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: pct,
                            minHeight: 6,
                            backgroundColor: const Color(0xFFE5E7EB),
                            valueColor: AlwaysStoppedAnimation(_statusColor(status)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: _statusBg(status),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          _statusLabel(status),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: _statusColor(status),
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Icon(
                        isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                        size: 16,
                        color: const Color(0xFF475569),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: Color(0xFFD9DEE0))),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Riwayat transaksi (dummy)',
                          style: TextStyle(fontSize: 12, color: Color(0xFF475569)),
                        ),
                        Text(
                          '${pos.transaksi.length} catatan',
                          style: const TextStyle(fontSize: 12, color: Color(0xFF475569)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    for (final tx in pos.transaksi)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(tx.keterangan, style: const TextStyle(fontSize: 12.5)),
                                  Text(
                                    tx.tanggal,
                                    style: const TextStyle(fontSize: 11, color: Color(0xFF475569)),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '-${_formatRupiah(tx.nominal)}',
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: _bad,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
