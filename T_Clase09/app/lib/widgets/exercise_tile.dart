import 'package:flutter/material.dart';
import '../models/exercise.dart';
import '../theme/app_colors.dart';
import 'press_scale.dart';
import 'rank_badge.dart';

class ExerciseTile extends StatelessWidget {
  final Exercise exercise;
  final VoidCallback? onTap;

  const ExerciseTile({super.key, required this.exercise, this.onTap});

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: exercise.justRankedUp
              ? Border.all(color: exercise.rank.color, width: 1.4)
              : Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: exercise.rank.color.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.fitness_center,
                  color: exercise.rank.color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exercise.name,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${exercise.muscleGroup} · PR ${exercise.personalRecordKg.toStringAsFixed(0)} kg',
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: exercise.rankProgress,
                      minHeight: 4,
                      backgroundColor: AppColors.surfaceVariant,
                      valueColor:
                          AlwaysStoppedAnimation(exercise.rank.color),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            RankBadge(rank: exercise.rank, pulsing: exercise.justRankedUp),
          ],
        ),
      ),
    );
  }
}
