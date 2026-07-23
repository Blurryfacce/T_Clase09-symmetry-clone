import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum ExerciseRank { bronce, plata, oro, platino, diamante }

extension ExerciseRankX on ExerciseRank {
  String get label => switch (this) {
        ExerciseRank.bronce => 'Bronce',
        ExerciseRank.plata => 'Plata',
        ExerciseRank.oro => 'Oro',
        ExerciseRank.platino => 'Platino',
        ExerciseRank.diamante => 'Diamante',
      };

  Color get color => switch (this) {
        ExerciseRank.bronce => AppColors.rankBronze,
        ExerciseRank.plata => AppColors.rankSilver,
        ExerciseRank.oro => AppColors.rankGold,
        ExerciseRank.platino => AppColors.rankPlatinum,
        ExerciseRank.diamante => AppColors.rankDiamond,
      };
}

class Exercise {
  final String id;
  final String name;
  final String muscleGroup;
  final ExerciseRank rank;
  final double rankProgress; // 0.0 - 1.0 hacia el siguiente rango
  final double personalRecordKg;
  final bool justRankedUp;

  const Exercise({
    required this.id,
    required this.name,
    required this.muscleGroup,
    required this.rank,
    required this.rankProgress,
    required this.personalRecordKg,
    this.justRankedUp = false,
  });
}
