class Activity {
  final String id;
  final String type;
  final double duration; // in minutes
  final int calories;
  final DateTime date;

  Activity({
    required this.id,
    required this.type,
    required this.duration,
    required this.calories,
    required this.date,
  });
}
