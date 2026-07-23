enum Difficulty { principiante, intermedio, avanzado }

class Routine {
  final String id;
  final String name;
  final List<String> muscleGroups;
  final int exerciseCount;
  final int durationMinutes;
  final Difficulty difficulty;
  final bool isAiGenerated;
  final DateTime? lastPerformed;

  const Routine({
    required this.id,
    required this.name,
    required this.muscleGroups,
    required this.exerciseCount,
    required this.durationMinutes,
    required this.difficulty,
    required this.isAiGenerated,
    this.lastPerformed,
  });
}
