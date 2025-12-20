import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/theme/light_theme.dart';
import 'core/utils/constant.dart';
import 'core/utils/dummy_data.dart';
import 'core/utils/service_locator.dart';
import 'feature/Home_Screen/model/task_model.dart';
import 'feature/Home_Screen/view/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ServiceLocator.init();
  await Hive.initFlutter();
  Hive.registerAdapter(TaskModelAdapter());
  await Hive.openBox<TaskModel>(AppConstants.tasksBoxName);
  insertDummyDataIfEmpty();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Task Manager',
        theme: lightTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
