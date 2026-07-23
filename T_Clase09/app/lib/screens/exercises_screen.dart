import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/exercise.dart';
import '../theme/app_colors.dart';
import '../widgets/exercise_tile.dart';
import '../widgets/shimmer_placeholder.dart';
import '../widgets/staggered_entrance.dart';

/// Pantalla de ejercicios.
///
/// Fase C — mejora de UX: en la app original, encontrar un ejercicio
/// puntual dentro del catálogo de +300 requiere abrir una pantalla de
/// búsqueda aparte (varios taps). Aquí la búsqueda y los filtros por
/// grupo muscular son persistentes (pinned) sobre la propia lista,
/// reduciendo la interacción a un solo tap/scroll.
class ExercisesScreen extends StatefulWidget {
  const ExercisesScreen({super.key});

  @override
  State<ExercisesScreen> createState() => _ExercisesScreenState();
}

class _ExercisesScreenState extends State<ExercisesScreen> {
  List<Exercise>? _allExercises;
  String _query = '';
  String? _selectedGroup;

  static const _groups = [
    'Pecho',
    'Espalda',
    'Piernas',
    'Hombro',
    'Bíceps',
    'Tríceps',
    'Core',
    'Glúteos',
    'Cardio',
  ];

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) setState(() => _allExercises = MockData.generateExercises());
    });
  }

  List<Exercise> get _filtered {
    final source = _allExercises ?? const <Exercise>[];
    return source.where((e) {
      final matchesQuery =
          _query.isEmpty || e.name.toLowerCase().contains(_query.toLowerCase());
      final matchesGroup = _selectedGroup == null || e.muscleGroup == _selectedGroup;
      return matchesQuery && matchesGroup;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = _allExercises == null;
    final results = _filtered;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: const Text('Ejercicios'),
            pinned: false,
            floating: true,
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _SearchFilterDelegate(
              onQueryChanged: (v) => setState(() => _query = v),
              selectedGroup: _selectedGroup,
              groups: _groups,
              onGroupSelected: (g) => setState(
                () => _selectedGroup = _selectedGroup == g ? null : g,
              ),
              resultCount: isLoading ? null : results.length,
            ),
          ),
          if (isLoading)
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => const ShimmerPlaceholder(height: 96),
                childCount: 8,
              ),
            )
          else if (results.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: _EmptyState(),
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final exercise = results[index];
                  return StaggeredEntrance(
                    key: ValueKey(exercise.id),
                    index: index,
                    child: ExerciseTile(exercise: exercise),
                  );
                },
                childCount: results.length,
              ),
            ),
          const SliverPadding(padding: EdgeInsets.only(bottom: 16)),
        ],
      ),
    );
  }
}

class _SearchFilterDelegate extends SliverPersistentHeaderDelegate {
  final ValueChanged<String> onQueryChanged;
  final String? selectedGroup;
  final List<String> groups;
  final ValueChanged<String> onGroupSelected;
  final int? resultCount;

  _SearchFilterDelegate({
    required this.onQueryChanged,
    required this.selectedGroup,
    required this.groups,
    required this.onGroupSelected,
    required this.resultCount,
  });

  @override
  double get minExtent => 108;

  @override
  double get maxExtent => 108;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        children: [
          TextField(
            onChanged: onQueryChanged,
            style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
            decoration: InputDecoration(
              hintText: 'Buscar ejercicio...',
              hintStyle: const TextStyle(color: AppColors.textSecondary),
              prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary, size: 20),
              suffixText: resultCount != null ? '$resultCount' : null,
              suffixStyle: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
              filled: true,
              fillColor: AppColors.surface,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 32,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: groups.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final group = groups[index];
                final selected = group == selectedGroup;
                return ChoiceChip(
                  label: Text(group),
                  selected: selected,
                  onSelected: (_) => onGroupSelected(group),
                  labelStyle: TextStyle(
                    fontSize: 12,
                    color: selected ? Colors.white : AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                  selectedColor: AppColors.primary,
                  backgroundColor: AppColors.surface,
                  side: BorderSide.none,
                  visualDensity: VisualDensity.compact,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _SearchFilterDelegate oldDelegate) {
    return oldDelegate.selectedGroup != selectedGroup ||
        oldDelegate.resultCount != resultCount;
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, color: AppColors.textSecondary, size: 40),
            SizedBox(height: 12),
            Text(
              'No se encontraron ejercicios',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
