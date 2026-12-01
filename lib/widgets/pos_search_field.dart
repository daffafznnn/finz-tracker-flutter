import 'package:flutter/material.dart';

/// Search field untuk mencari pos keuangan berdasarkan nama.
class PosSearchField extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const PosSearchField({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: "contoh: transportasi, kos...",
        labelText: 'Cari pos keuangan',
        prefixIcon: const Icon(Icons.search, size: 18),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFD9DEE0)),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
    );
  }
}
