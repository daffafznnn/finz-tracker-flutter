import 'package:flutter/material.dart';

/// Ditampilkan saat hasil pencarian pos keuangan kosong.
class EmptyState extends StatelessWidget {
  final String query;

  const EmptyState({super.key, required this.query});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 16),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFD9DEE0), style: BorderStyle.solid),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          const Icon(Icons.search_off, size: 32, color: Color(0xFF475569)),
          const SizedBox(height: 10),
          Text(
            "Pos '$query' tidak ditemukan.",
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: Color(0xFF475569)),
          ),
        ],
      ),
    );
  }
}
