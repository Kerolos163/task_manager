abstract class HomeState {}

class HomeInitial extends HomeState {}

class TaskCompletedState extends HomeState {}

class AddTaskLoadingState extends HomeState {}

class AddTaskSuccessState extends HomeState {}

class AddTaskErrorState extends HomeState {
  final String error;

  AddTaskErrorState(this.error);
}

class GetAllTasksLoadingState extends HomeState {}

class GetAllTasksSuccessState extends HomeState {}

class GetAllTasksErrorState extends HomeState {
  final String error;

  GetAllTasksErrorState(this.error);
}
