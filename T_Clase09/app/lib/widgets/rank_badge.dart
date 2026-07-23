import 'package:flutter/material.dart';
import '../models/exercise.dart';

class RankBadge extends StatelessWidget {
  final ExerciseRank rank;
  final bool pulsing;

  const RankBadge({super.key, required this.rank, this.pulsing = false});

  @override
  Widget build(BuildContext context) {
    final badge = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: rank.color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: rank.color.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.military_tech_rounded, size: 14, color: rank.color),
          const SizedBox(width: 4),
          Text(
            rank.label,
            style: TextStyle(
              color: rank.color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );

    if (!pulsing) return badge;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.85, end: 1.0),
      duration: const Duration(milliseconds: 700),
      curve: Curves.elasticOut,
      builder: (context, value, child) => Transform.scale(scale: value, child: child),
      child: badge,
    );
  }
}
