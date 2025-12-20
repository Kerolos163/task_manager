import 'package:hive/hive.dart';
import 'package:task_manager/core/utils/constant.dart';

import '../../feature/Home_Screen/model/task_model.dart';

List<TaskModel> dummyData = List.generate(
  10000,
  (index) => TaskModel(
    id: '${index + 1}',
    title: 'Task ${index + 1}',
    description: 'Description ${index + 1}',
    createdAt: DateTime.parse("2023-01-01").add(Duration(minutes: index)),
    isCompleted: index % 2 == 0,
    type: index % 2 == 0 ? 'Personal' : 'Work',
  ),
);

void insertDummyDataIfEmpty() {
  final box = Hive.box<TaskModel>(AppConstants.tasksBoxName);

  if (box.isEmpty) {
    for (var task in dummyData) {
      box.put(task.id, task);
    }
  }
}
