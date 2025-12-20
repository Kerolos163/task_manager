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

  bool showIsCompleted = false;
  String selectedValue = 'Work';
  List<String> taskTypes = ['Work', 'Personal'];
  List<TaskModel> tasks = [];
  String searchValue = '';
  Timer? debounce;
  double percent = 0.0;
  StreamSubscription<List<TaskModel>>? _subscription;

  String? selectedFilterType;
  String? selectedFilterStatus;
  String ascending = "Ascending";

  void changeSelectedFilterType(String? type) {
    log(type ?? "null");
    log(selectedFilterType ?? "null");

    log("${type == selectedFilterType}");
    if (type == selectedFilterType) {
      selectedFilterType = null;
    } else {
      selectedFilterType = type;
    }
    listenToTasks();
    emit(ChangeSelectedFilterTypeState());
  }

  void sortByDate(String type) {
    if (type == 'Descending') {
      ascending = "Descending";
    } else {
      ascending = "Ascending";
    }
    listenToTasks();
    emit(SortByDateState());
  }

  void changeSelectedFilterStatus(String? status) {
    if (status == selectedFilterStatus) {
      selectedFilterStatus = null;
    } else {
      selectedFilterStatus = status;
    }
    listenToTasks();
    emit(ChangeSelectedFilterStatusState());
  }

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
      emit(GetAllTasksSuccessState());
    } on Exception catch (e) {
      emit(GetAllTasksErrorState(e.toString()));
    }
  }

  void listenToTasks() {
    _subscription?.cancel();
    _subscription = db
        .watchTasks(
          type: selectedFilterType,
          ascending: ascending == "Ascending",
          isCompleted: selectedFilterStatus == 'Completed'
              ? true
              : selectedFilterStatus == 'Not Completed'
              ? false
              : null,
        )
        .listen((tasksList) {
          tasks = tasksList;
          calculatePercent(
            tasks.where((task) => task.isCompleted).length,
            tasks.length,
          );
          emit(GetAllTasksSuccessState());
        });
  }

  void calculatePercent(int completedTasks, int totalTasks) {
    if (totalTasks == 0) {
      percent = 0.0;
    } else {
      percent = completedTasks / totalTasks;
    }
    emit(PercentCalculatedState());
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

  void searchTasksInDb({
    String? keyword,
    bool? showIsCompleted,
    String? selectedValue,
    bool ascending = true,
  }) {
    if (debounce?.isActive ?? false) debounce?.cancel();
    debounce = Timer(const Duration(milliseconds: 500), () {
      _subscription?.cancel();
      _subscription = db.watchTasks(keyword: keyword).listen((tasksList) {
        tasks = tasksList;
        emit(GetAllTasksSuccessState());
      });
    });
  }

  dispose() {
    debounce?.cancel();
    super.close();
  }
}
