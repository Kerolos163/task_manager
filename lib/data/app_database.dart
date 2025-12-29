import 'dart:io';
import '../core/extensions/task.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import '../feature/Home_Screen/model/task_model.dart';
import 'tasks_table.dart';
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

  Stream<List<TaskModel>> watchTasks({
    String? keyword,
    bool? isCompleted,
    String? type,
    bool ascending = true,
    int limit = 10,
    int offset = 0,
  }) {
    final query = select(tasks);

    if (keyword != null && keyword.isNotEmpty) {
      query.where(
        (tbl) =>
            (tbl.title.like('%$keyword%') | tbl.description.like('%$keyword%')),
      );
    }

    if (isCompleted != null) {
      query.where((tbl) => tbl.isCompleted.equals(isCompleted));
    }

    if (type != null && type.isNotEmpty) {
      query.where((tbl) => tbl.type.equals(type));
    }

    if (ascending) {
      query.orderBy([(tbl) => OrderingTerm.asc(tbl.createdAt)]);
    } else {
      query.orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)]);
    }

    query.limit(limit, offset: offset);
    return query.watch().map((rows) => rows.map((e) => e.toModel()).toList());
  }

  Future<bool> updateTask(Task task) {
    return update(tasks).replace(task);
  }

  Future<int> deleteTask(Task task) {
    return delete(tasks).delete(task);
  }

  Future<int> countAllTasks() async {
    final result = await customSelect(
      'SELECT COUNT(*) AS total FROM tasks',
      readsFrom: {tasks},
    ).getSingle();

    return result.data['total'] as int;
  }

  Future<int> countCompletedTasks() async {
    final result = await customSelect(
      'SELECT COUNT(*) AS completed FROM tasks WHERE is_completed = 1',
      readsFrom: {tasks},
    ).getSingle();

    return result.data['completed'] as int;
  }
}
