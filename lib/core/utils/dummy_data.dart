import 'dart:developer';
import 'service_locator.dart';
import '../../data/app_database.dart';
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

Future<void> insertDummyData() async {
  final db = getIt<AppDatabase>();
  final companions = dummyData.map((task) => task.toCompanion()).toList();

  //* check if there is already data
  final count = await db
      .customSelect('SELECT COUNT(*) AS count FROM tasks')
      .getSingle();

  final existingCount = count.data['count'] as int;
  log('Existing tasks count: $existingCount');

  if (existingCount > 0) return;

  await db.batch((batch) {
    batch.insertAll(db.tasks, companions);
  });
}
