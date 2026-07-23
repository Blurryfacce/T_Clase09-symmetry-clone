class HistoryEntry {
  final String id;
  final String routineName;
  final DateTime date;
  final int durationMinutes;
  final double totalVolumeKg;
  final int caloriesBurned;
  final bool personalRecordHit;

  const HistoryEntry({
    required this.id,
    required this.routineName,
    required this.date,
    required this.durationMinutes,
    required this.totalVolumeKg,
    required this.caloriesBurned,
    this.personalRecordHit = false,
  });
}
