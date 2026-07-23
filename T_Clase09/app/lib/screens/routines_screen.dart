import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/routine.dart';
import '../theme/app_colors.dart';
import '../widgets/routine_card.dart';
import '../widgets/shimmer_placeholder.dart';
import '../widgets/staggered_entrance.dart';

class RoutinesScreen extends StatefulWidget {
  const RoutinesScreen({super.key});

  @override
  State<RoutinesScreen> createState() => _RoutinesScreenState();
}

class _RoutinesScreenState extends State<RoutinesScreen> {
  List<Routine>? _routines;

  @override
  void initState() {
    super.initState();
    // Simula la carga inicial de datos (skeleton loader).
    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) setState(() => _routines = MockData.generateRoutines());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis rutinas')),
      body: _routines == null ? _buildLoading() : _buildList(_routines!),
    );
  }

  Widget _buildLoading() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: 8,
      itemBuilder: (context, index) => const ShimmerPlaceholder(height: 132),
    );
  }

  Widget _buildList(List<Routine> routines) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
      itemCount: routines.length,
      // itemExtent-like hint no aplica (altura variable), pero se usa
      // `addAutomaticKeepAlives:false` implícito de ListView.builder y
      // claves estables para minimizar reconstrucciones en scroll.
      itemBuilder: (context, index) {
        final routine = routines[index];
        return StaggeredEntrance(
          key: ValueKey(routine.id),
          index: index,
          child: RoutineCard(
            routine: routine,
            onTap: () => _showSnack(context, routine.name),
          ),
        );
      },
    );
  }

  void _showSnack(BuildContext context, String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Abriendo "$name"'),
        backgroundColor: AppColors.surfaceVariant,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
