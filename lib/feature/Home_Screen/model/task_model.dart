import 'package:equatable/equatable.dart';

class TaskModel extends Equatable {
  final String title;
  final String description;
  final DateTime dueDate;
  final bool isCompleted;

  const TaskModel({
    required this.title,
    required this.description,
    required this.dueDate,
    this.isCompleted = false,
  });

  @override
  List<Object?> get props => [title, description, dueDate, isCompleted];
}
