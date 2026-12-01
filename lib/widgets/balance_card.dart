import 'package:flutter/material.dart';

/// Kartu ringkasan saldo di bagian atas layar — Container gelap + Stack (label
/// periode mengambang) + Row/Expanded (dua kolom Dialokasikan vs Terpakai).
class BalanceCard extends StatelessWidget {
  final int totalAlokasi;
  final int totalTerpakai;

  const BalanceCard({
    super.key,
    required this.totalAlokasi,
    required this.totalTerpakai,
  });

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

  @override
  Widget build(BuildContext context) {
    final sisa = totalAlokasi - totalTerpakai;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF14181D),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          const Positioned(
            top: 0,
            right: 0,
            child: Text(
              'November 2026',
              style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 11),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Sisa Alokasi Keseluruhan',
                style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 12),
              ),
              const SizedBox(height: 6),
              Text(
                _formatRupiah(sisa),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _SplitItem(
                      label: 'Total Dialokasikan',
                      value: _formatRupiah(totalAlokasi),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SplitItem(
                      label: 'Total Terpakai',
                      value: _formatRupiah(totalTerpakai),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SplitItem extends StatelessWidget {
  final String label;
  final String value;

  const _SplitItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 11)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
