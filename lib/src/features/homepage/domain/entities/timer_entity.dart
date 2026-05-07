class TimerEntity {
  final String id;
  final String title;
  final int durationSeconds;
  final int colorHex;
  final bool isDefault;
  final DateTime createdAt;
  final DateTime updatedAt;

  TimerEntity({
    required this.id, 
    required this.title, 
    required this.durationSeconds, 
    required this.colorHex, 
    required this.isDefault, 
    required this.createdAt, 
    required this.updatedAt});
  }