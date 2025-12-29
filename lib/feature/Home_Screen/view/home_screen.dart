import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../../core/utils/app_strings.dart';
import '../../../core/utils/service_locator.dart';
import '../model/task_model.dart';
import '../viewmodel/cubit.dart';
import '../viewmodel/state.dart';
import 'widget/custom_drawer_widget.dart';
import 'widget/custom_floating_action_button.dart';
import 'widget/custom_model_sheet_body.dart';
import 'widget/custom_task_widget.dart';
import 'widget/percentage_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late ScrollController? controller;
  @override
  void initState() {
    controller = ScrollController();

    controller!.addListener(listener);
    super.initState();
  }

  void listener() {
    if (controller!.position.pixels + 100 >=
        controller!.position.maxScrollExtent) {
      getIt<HomeCubit>().loadMoreTasks();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<HomeCubit>(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: Text(AppStrings.welcomeMessage),
              actions: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: PercentageWidget(),
                ),
              ],
            ),
            drawer: CustomDrawerWidget(),
            body: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      child: TextField(
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(color: Colors.black),
                        decoration: InputDecoration(
                          hintText: AppStrings.searchTasks,
                          prefixIcon: Icon(Icons.search),
                        ),
                        onChanged: (value) => HomeCubit.get(
                          context,
                        ).searchTasksInDb(keyword: value),
                      ),
                    ),
                    Expanded(
                      child: MasonryGridView.count(
                        controller: controller,
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.all(10),
                        crossAxisCount: 2,
                        mainAxisSpacing: 5,
                        crossAxisSpacing: 5,
                        itemCount: HomeCubit.get(context).tasks.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () => openBottonSheet(
                              context,
                              taskModel: HomeCubit.get(context).tasks[index],
                            ),
                            child: CustomTaskWidget(
                              task: HomeCubit.get(context).tasks[index],
                              isCompleted: HomeCubit.get(
                                context,
                              ).tasks[index].isCompleted,
                              index: index,
                              homeCubit: HomeCubit.get(context),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
            floatingActionButton: CustomFloatingActionButton(
              onPressed: () => openBottonSheet(context),
            ),
          );
        },
      ),
    );
  }

  Future<dynamic> openBottonSheet(
    BuildContext context, {
    TaskModel? taskModel,
  }) {
    return showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.white,
      builder: (context) => CustomModelSheetBody(taskModel: taskModel),
    );
  }
}
