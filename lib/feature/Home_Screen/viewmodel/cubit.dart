import 'dart:async';
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/extensions/task.dart';
import '../../../data/app_database.dart';
import '../model/task_model.dart';
import 'state.dart';

class HomeCubit extends Cubit<HomeState> {
  final AppDatabase db;
  HomeCubit(this.db) : super(HomeInitial()) {
    listenToTasks();
  }
  static HomeCubit get(context) => BlocProvider.of(context);
  StreamSubscription<List<TaskModel>>? _sub;

  bool showIsCompleted = false;
  String selectedValue = 'Work';
  List<String> taskTypes = ['Work', 'Personal'];
  List<TaskModel> tasks = [];
  String searchValue = '';
  List<TaskModel> searchedTasks = [];
  Timer? debounce;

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
    searchTasks();
  }

  void addTask({required TaskModel task}) async {
    try {
      emit(AddTaskLoadingState());
      await db.createTask(task.toCompanion());
      emit(AddTaskSuccessState());
    } on Exception catch (e) {
      emit(AddTaskErrorState(e.toString()));
    }
  }

  Future<void> getAllTasks() async {
    tasks = [];
    try {
      emit(GetAllTasksLoadingState());
      final dbTasks = await db.getAllTasks();
      tasks = dbTasks.map((task) => task.toModel()).toList();
      tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      searchTasks();
      emit(GetAllTasksSuccessState());
    } on Exception catch (e) {
      emit(GetAllTasksErrorState(e.toString()));
    }
  }

  void listenToTasks() {
    _sub?.cancel();
    _sub = db.watchTasks().listen((tasksList) {
      tasks = tasksList;
      searchTasks();
      emit(GetAllTasksSuccessState());
    });
  }

  Future<void> deleteTask({required TaskModel taskModel}) async {
    try {
      emit(DeleteTaskLoadingState());
      log(taskModel.toString());
      await db.deleteTask(taskModel.toDriftTask());
      emit(DeleteTaskSuccessState());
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
    } on Exception catch (e) {
      emit(UpdateTaskErrorState(e.toString()));
    }
  }

  void searchTasks() {
    if (debounce?.isActive ?? false) debounce?.cancel();
    debounce = Timer(const Duration(milliseconds: 350), () {
      if (searchValue.isEmpty) {
        searchedTasks = [];
      } else {
        searchedTasks = tasks
            .where(
              (task) =>
                  task.title.toLowerCase().contains(
                    searchValue.toLowerCase(),
                  ) ||
                  task.description.toLowerCase().contains(
                    searchValue.toLowerCase(),
                  ),
            )
            .toList();
        log(searchedTasks.toString());
      }
      emit(SearchTasksState());
    });
  }

  dispose() {
    debounce?.cancel();
    super.close();
  }
}
