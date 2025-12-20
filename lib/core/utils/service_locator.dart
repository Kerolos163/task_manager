import 'package:get_it/get_it.dart';

import '../../data/app_database.dart';
import '../../feature/Home_Screen/viewmodel/cubit.dart';

final getIt = GetIt.instance;

class ServiceLocator {
  static void init() {
    getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());
    getIt.registerLazySingleton<HomeCubit>(() => HomeCubit(getIt<AppDatabase>()));
  }
}
