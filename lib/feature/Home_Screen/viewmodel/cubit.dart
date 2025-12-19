import 'package:flutter_bloc/flutter_bloc.dart';
import 'state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  static HomeCubit get(context) => BlocProvider.of(context);

  bool showIsCompleted = false;
  void toggleShowIsCompleted() {
    showIsCompleted = !showIsCompleted;
    emit(TaskCompletedState());
  }
}
