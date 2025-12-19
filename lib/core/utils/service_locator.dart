import 'package:get_it/get_it.dart';

import '../../feature/Home_Screen/viewmodel/cubit.dart';

final getIt = GetIt.instance;

class ServiceLocator {
  static void init() {
    getIt.registerLazySingleton<HomeCubit>(() => HomeCubit());
  }
}
