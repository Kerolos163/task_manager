import 'package:drift/drift.dart';
import 'package:equatable/equatable.dart';

import '../../../data/app_database.dart';

class TaskModel extends Equatable {
  final int? id;
  final String title;
  final String description;
  final DateTime createdAt;
  final bool isCompleted;
  final String type;

  const TaskModel({
    this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    this.isCompleted = false,
    required this.type,
  });

  TaskModel copyWith({
    int? id,
    String? title,
    String? description,
    DateTime? createdAt,
    bool? isCompleted,
    String? type,
  }) {
    return TaskModel(
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
      type: type ?? this.type,
    );
  }

  //? Convert TaskModel to TasksCompanion to fit Drift database operations
  TasksCompanion toCompanion() {
    return TasksCompanion(
      title: Value(title),
      description: Value(description),
      createdAt: Value(createdAt),
      isCompleted: Value(isCompleted),
      type: Value(type),
    );
  }

  //? Convert TaskModel to Task to fit Drift database operations
  Task toDriftTask() {
    return Task(
      id: id!,
      title: title,
      description: description,
      createdAt: createdAt,
      isCompleted: isCompleted,
      type: type,
    );
  }

  @override
  List<Object?> get props => [id, title, description, createdAt, isCompleted, type];
}
