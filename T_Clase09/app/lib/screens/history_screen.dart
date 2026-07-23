import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/history_entry.dart';
import '../widgets/history_tile.dart';
import '../widgets/shimmer_placeholder.dart';
import '../widgets/staggered_entrance.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<HistoryEntry>? _entries;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 700), () {
      if (mounted) setState(() => _entries = MockData.generateHistory());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Historial')),
      body: _entries == null ? _buildLoading() : _buildList(_entries!),
    );
  }

  Widget _buildLoading() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: 10,
      itemBuilder: (context, index) => const ShimmerPlaceholder(height: 108),
    );
  }

  Widget _buildList(List<HistoryEntry> entries) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: entries.length,
      itemBuilder: (context, index) {
        final entry = entries[index];
        return StaggeredEntrance(
          key: ValueKey(entry.id),
          index: index,
          child: HistoryTile(entry: entry),
        );
      },
    );
  }
}
