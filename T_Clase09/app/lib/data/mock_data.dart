import 'dart:math';
import '../models/exercise.dart';
import '../models/history_entry.dart';
import '../models/routine.dart';

/// Generadores de datos simulados extensos, usados para probar que las
/// listas mantienen scroll fluido (60 FPS) con volúmenes de datos grandes,
/// tal como lo pide el punto "Performance" del taller.
class MockData {
  MockData._();

  static final Random _rng = Random(42);

  static const _muscleGroups = [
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

  static const _routineAdjectives = [
    'Fuerza Total',
    'Hipertrofia',
    'Push Day',
    'Pull Day',
    'Leg Day',
    'Full Body',
    'Definición',
    'Volumen',
    'Explosivo',
    'Resistencia',
  ];

  static const _exerciseNames = [
    'Press de banca',
    'Sentadilla',
    'Peso muerto',
    'Dominadas',
    'Press militar',
    'Remo con barra',
    'Curl de bíceps',
    'Extensión de tríceps',
    'Elevaciones laterales',
    'Zancadas',
    'Hip thrust',
    'Face pull',
    'Fondos en paralelas',
    'Prensa de piernas',
    'Curl femoral',
    'Plancha',
    'Crunch abdominal',
    'Remo en polea',
    'Press inclinado',
    'Peso muerto rumano',
  ];

  static List<Routine> generateRoutines({int count = 40}) {
    return List.generate(count, (i) {
      final groups = List<String>.generate(
        1 + _rng.nextInt(3),
        (_) => _muscleGroups[_rng.nextInt(_muscleGroups.length)],
      ).toSet().toList();
      return Routine(
        id: 'routine_$i',
        name:
            '${_routineAdjectives[i % _routineAdjectives.length]} ${(i ~/ _routineAdjectives.length) + 1}',
        muscleGroups: groups,
        exerciseCount: 4 + _rng.nextInt(8),
        durationMinutes: 30 + _rng.nextInt(60),
        difficulty: Difficulty.values[_rng.nextInt(Difficulty.values.length)],
        isAiGenerated: _rng.nextBool(),
        lastPerformed: _rng.nextBool()
            ? DateTime.now().subtract(Duration(days: _rng.nextInt(30)))
            : null,
      );
    });
  }

  static List<Exercise> generateExercises({int count = 320}) {
    return List.generate(count, (i) {
      final baseName = _exerciseNames[i % _exerciseNames.length];
      final variant = i ~/ _exerciseNames.length;
      final progress = _rng.nextDouble();
      return Exercise(
        id: 'exercise_$i',
        name: variant == 0 ? baseName : '$baseName ${variant + 1}',
        muscleGroup: _muscleGroups[i % _muscleGroups.length],
        rank: ExerciseRank.values[_rng.nextInt(ExerciseRank.values.length)],
        rankProgress: progress,
        personalRecordKg: (20 + _rng.nextInt(140)).toDouble(),
        justRankedUp: progress > 0.94,
      );
    });
  }

  static List<HistoryEntry> generateHistory({int count = 150}) {
    return List.generate(count, (i) {
      return HistoryEntry(
        id: 'history_$i',
        routineName:
            '${_routineAdjectives[i % _routineAdjectives.length]} ${(i ~/ _routineAdjectives.length) + 1}',
        date: DateTime.now().subtract(Duration(days: i)),
        durationMinutes: 25 + _rng.nextInt(70),
        totalVolumeKg: (800 + _rng.nextInt(6000)).toDouble(),
        caloriesBurned: 150 + _rng.nextInt(500),
        personalRecordHit: _rng.nextDouble() > 0.82,
      );
    });
  }
}
