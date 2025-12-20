import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:task_manager/data/tasks_table.dart';
import 'package:path/path.dart' as p;
part 'app_database.g.dart';

@DriftDatabase(tables: [Tasks])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static LazyDatabase _openConnection() {
    return LazyDatabase(() async {
      final dir = await getApplicationDocumentsDirectory();
      final file = File(p.join(dir.path, 'tasks.sqlite'));
      return NativeDatabase(file);
    });
  }

  //! CRUD Operations
  Future<int> createTask(TasksCompanion task) {
    return into(tasks).insert(task);
  }

  Future<List<Task>> getAllTasks() {
    return select(tasks).get();
  }

  Future<bool> updateTask(Task task) {
    return update(tasks).replace(task);
  }

  Future<int> deleteTask(Task task) {
    return delete(tasks).delete(task);
  }
}
