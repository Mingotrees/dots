import 'package:equatable/equatable.dart';

class TaskTab extends Equatable {
  const TaskTab({required this.id, required this.label, this.sortOrder = 0});

  final String id;
  final String label;
  final int sortOrder;

  @override
  List<Object?> get props => [id, label, sortOrder];
}
