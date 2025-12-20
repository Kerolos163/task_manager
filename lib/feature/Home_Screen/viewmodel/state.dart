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

class DeleteTaskLoadingState extends HomeState {}

class DeleteTaskSuccessState extends HomeState {}

class DeleteTaskErrorState extends HomeState {
  final String error;

  DeleteTaskErrorState(this.error);
}

class UpdateTaskLoadingState extends HomeState {}

class UpdateTaskSuccessState extends HomeState {}

class UpdateTaskErrorState extends HomeState {
  final String error;

  UpdateTaskErrorState(this.error);
}

class ChangeSelectedValueState extends HomeState {}

class SearchTasksState extends HomeState {}

class PercentCalculatedState extends HomeState {}

class ChangeSelectedFilterTypeState extends HomeState {}

class SortByDateState extends HomeState {}

class ChangeSelectedFilterStatusState extends HomeState {}