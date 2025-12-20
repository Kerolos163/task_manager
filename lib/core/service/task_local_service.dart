import 'package:hive/hive.dart';

import '../../feature/Home_Screen/model/task_model.dart';

class TaskLocalService {
  final Box<TaskModel> box;

  TaskLocalService({required this.box});

  List<TaskModel> getAllTasks() {
    return box.values.toList();
  }

  Future<void> addTask(TaskModel task) async {
    await box.put(task.id, task);
  }

  Future<void> deleteTask(TaskModel task) async {
    await box.delete(task.id);
  }

  Future<void> updateTask(TaskModel task) async {
    await box.put(task.id, task);
  }
}
