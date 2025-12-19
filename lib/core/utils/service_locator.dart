import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:task_manager/core/utils/constant.dart';

import '../../feature/Home_Screen/model/task_model.dart';
import '../../feature/Home_Screen/viewmodel/cubit.dart';
import '../service/task_local_service.dart';

final getIt = GetIt.instance;

class ServiceLocator {
  static void init() {
    getIt.registerLazySingleton<Box<TaskModel>>(
      () => Hive.box<TaskModel>(AppConstants.tasksBoxName),
    );

    getIt.registerLazySingleton<TaskLocalService>(
      () => TaskLocalService(box: getIt()),
    );

    getIt.registerLazySingleton<HomeCubit>(
      () => HomeCubit(getIt<TaskLocalService>()),
    );
  }
}
