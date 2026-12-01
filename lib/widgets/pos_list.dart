import 'package:flutter/material.dart';
import '../models/pos_keuangan.dart';
import 'pos_card.dart';

/// Daftar pos keuangan — ListView.builder (dipilih atas GridView, lihat
/// design-plan §7: konten tiap pos berupa baris + progress bar, lebih natural
/// vertikal daripada grid kotak).
///
/// Di-nest di dalam SingleChildScrollView milik parent, jadi shrinkWrap: true
/// dan physics: NeverScrollableScrollPhysics (satu area scroll saja per layar).
class PosList extends StatelessWidget {
  final List<PosKeuangan> posList;
  final Set<String> expandedIds;
  final ValueChanged<String>? onToggle;

  const PosList({
    super.key,
    required this.posList,
    this.expandedIds = const {},
    this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: posList.length,
      itemBuilder: (context, index) {
        final pos = posList[index];
        return PosCard(
          pos: pos,
          isExpanded: expandedIds.contains(pos.id),
          onToggle: onToggle == null ? null : () => onToggle!(pos.id),
        );
      },
    );
  }
}
