import 'package:flutter/material.dart';
import '../models/history_entry.dart';
import '../theme/app_colors.dart';
import 'press_scale.dart';

class HistoryTile extends StatelessWidget {
  final HistoryEntry entry;
  final VoidCallback? onTap;

  const HistoryTile({super.key, required this.entry, this.onTap});

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date).inDays;
    if (diff == 0) return 'Hoy';
    if (diff == 1) return 'Ayer';
    return 'Hace $diff días';
  }

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            Column(
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.secondary,
                  size: 22,
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          entry.routineName,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (entry.personalRecordHit)
                        const Padding(
                          padding: EdgeInsets.only(left: 6),
                          child: Icon(Icons.local_fire_department,
                              color: AppColors.primary, size: 16),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatDate(entry.date),
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _Stat(icon: Icons.timer_outlined, value: '${entry.durationMinutes} min'),
                      const SizedBox(width: 14),
                      _Stat(
                          icon: Icons.scale_outlined,
                          value: '${entry.totalVolumeKg.toStringAsFixed(0)} kg'),
                      const SizedBox(width: 14),
                      _Stat(
                          icon: Icons.local_fire_department_outlined,
                          value: '${entry.caloriesBurned} kcal'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String value;

  const _Stat({required this.icon, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.textSecondary),
        const SizedBox(width: 3),
        Text(value,
            style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary)),
      ],
    );
  }
}
