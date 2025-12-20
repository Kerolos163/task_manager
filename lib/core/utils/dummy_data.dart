import '../../feature/Home_Screen/model/task_model.dart';

List<TaskModel> dummyData = List.generate(
  10000,
  (index) => TaskModel(
    title: 'Task ${index + 1}',
    description: 'Description ${index + 1}',
    createdAt: DateTime.parse("2023-01-01").add(Duration(minutes: index)),
    isCompleted: index % 2 == 0,
    type: index % 2 == 0 ? 'Personal' : 'Work',
  ),
);

void insertDummyDataIfEmpty() {}
