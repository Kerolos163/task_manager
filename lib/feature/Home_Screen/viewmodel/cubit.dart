import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

import '../../../core/service/task_local_service.dart';
import '../model/task_model.dart';
import 'state.dart';

class HomeCubit extends Cubit<HomeState> {
  final TaskLocalService taskLocalService;
  HomeCubit(this.taskLocalService) : super(HomeInitial()) {
    getAllTasks();
  }
  static HomeCubit get(context) => BlocProvider.of(context);

  bool showIsCompleted = false;
  String selectedValue = 'Work';
  List<String> taskTypes = ['Work', 'Personal'];
  List<TaskModel> tasks = [];
  late Box<TaskModel> taskBox;

  void toggleShowIsCompleted() {
    showIsCompleted = !showIsCompleted;
    emit(TaskCompletedState());
  }

  void changeSelectedValue(String value) {
    selectedValue = value;
    emit(ChangeSelectedValueState());
  }

  void addTask({required TaskModel task}) async {
    try {
      emit(AddTaskLoadingState());
      await taskLocalService.addTask(task);
      emit(AddTaskSuccessState());
      getAllTasks();
    } on Exception catch (e) {
      emit(AddTaskErrorState(e.toString()));
    }
  }

  void getAllTasks() {
    try {
      tasks = [];
      emit(GetAllTasksLoadingState());
      tasks = taskLocalService.getAllTasks();
      tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      emit(GetAllTasksSuccessState());
    } on Exception catch (e) {
      emit(GetAllTasksErrorState(e.toString()));
    }
  }

  Future<void> deleteTask({required TaskModel taskModel}) async {
    try {
      emit(DeleteTaskLoadingState());
      log(taskModel.toString());
      await taskLocalService.deleteTask(taskModel);
      emit(DeleteTaskSuccessState());
      getAllTasks();
    } on Exception catch (e) {
      emit(DeleteTaskErrorState(e.toString()));
    }
  }

  Future<void> updateTask({required TaskModel taskModel}) async {
    try {
      emit(UpdateTaskLoadingState());
      await taskLocalService.updateTask(taskModel);
      emit(UpdateTaskSuccessState());
      getAllTasks();
    } on Exception catch (e) {
      emit(UpdateTaskErrorState(e.toString()));
    }
  }
}
