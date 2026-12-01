import 'package:flutter/material.dart';
import 'data/dummy_pos_data.dart';
import 'utils/pos_filter.dart';
import 'widgets/balance_card.dart';
import 'widgets/empty_state.dart';
import 'widgets/pos_list.dart';
import 'widgets/pos_search_field.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FinZ Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFEEF1F0),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _searchQuery = '';
  final Set<String> _expandedIds = {};

  void _toggleExpand(String id) {
    setState(() {
      if (_expandedIds.contains(id)) {
        _expandedIds.remove(id);
      } else {
        _expandedIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalAlokasi = dummyPosList.fold<int>(0, (sum, p) => sum + p.budget);
    final totalTerpakai = dummyPosList.fold<int>(0, (sum, p) => sum + p.terpakai);
    final hasilFilter = filterPos(dummyPosList, _searchQuery);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'FinZ Tracker',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const Text(
                'Dashboard alokasi dana · data dummy',
                style: TextStyle(fontSize: 13, color: Color(0xFF475569)),
              ),
              const SizedBox(height: 14),
              BalanceCard(totalAlokasi: totalAlokasi, totalTerpakai: totalTerpakai),
              const SizedBox(height: 18),
              PosSearchField(
                onChanged: (value) => setState(() => _searchQuery = value),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Pos Keuangan',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '${hasilFilter.length} pos',
                    style: const TextStyle(fontSize: 12, color: Color(0xFF475569)),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              if (hasilFilter.isEmpty)
                EmptyState(query: _searchQuery)
              else
                PosList(
                  posList: hasilFilter,
                  expandedIds: _expandedIds,
                  onToggle: _toggleExpand,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
