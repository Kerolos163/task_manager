import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/app_database.dart';
import '../model/task_model.dart';
import '../../../core/extensions/task.dart';
import 'state.dart';

class HomeCubit extends Cubit<HomeState> {
  final AppDatabase db;
  HomeCubit(this.db) : super(HomeInitial()) {
    getAllTasks();
  }
  static HomeCubit get(context) => BlocProvider.of(context);

  bool showIsCompleted = false;
  String selectedValue = 'Work';
  List<String> taskTypes = ['Work', 'Personal'];
  List<TaskModel> tasks = [];
  String searchValue = '';
  List<TaskModel> searchedTasks = [];

  void toggleShowIsCompleted() {
    showIsCompleted = !showIsCompleted;
    emit(TaskCompletedState());
  }

  void changeSelectedValue(String value) {
    selectedValue = value;
    emit(ChangeSelectedValueState());
  }

  void setSearchedValue(String value) {
    searchValue = value;
    filterTasks();
    emit(SearchTasksState());
  }

  void addTask({required TaskModel task}) async {
    try {
      emit(AddTaskLoadingState());
      await db.createTask(task.toCompanion());
      emit(AddTaskSuccessState());
      await getAllTasks();
    } on Exception catch (e) {
      emit(AddTaskErrorState(e.toString()));
    }
  }

  Future<void> getAllTasks() async {
    try {
      emit(GetAllTasksLoadingState());
      final dbTasks = await db.getAllTasks();
      tasks = dbTasks.map((task) => task.toModel()).toList();
      tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      log(tasks.toString());
      filterTasks();
      emit(GetAllTasksSuccessState());
    } on Exception catch (e) {
      emit(GetAllTasksErrorState(e.toString()));
    }
  }

  Future<void> deleteTask({required TaskModel taskModel}) async {
    try {
      emit(DeleteTaskLoadingState());
      log(taskModel.toString());
      await db.deleteTask(taskModel.toDriftTask());
      emit(DeleteTaskSuccessState());
      getAllTasks();
    } on Exception catch (e) {
      emit(DeleteTaskErrorState(e.toString()));
    }
  }

  Future<void> updateTask({required TaskModel taskModel}) async {
    log(taskModel.toString());
    try {
      emit(UpdateTaskLoadingState());
      await db.updateTask(taskModel.toDriftTask());
      emit(UpdateTaskSuccessState());
      getAllTasks();
    } on Exception catch (e) {
      emit(UpdateTaskErrorState(e.toString()));
    }
  }

  void filterTasks() {
    if (searchValue.isEmpty) {
      searchedTasks = [];
    } else {
      searchedTasks = tasks
          .where(
            (task) =>
                task.title.toLowerCase().contains(searchValue.toLowerCase()) ||
                task.description.toLowerCase().contains(
                  searchValue.toLowerCase(),
                ),
          )
          .toList();
      log(searchedTasks.toString());
    }
    emit(SearchTasksState());
  }
}
