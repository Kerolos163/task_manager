import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/core/utils/app_strings.dart';
import 'package:task_manager/core/utils/service_locator.dart';
import 'package:task_manager/feature/Home_Screen/view/widget/filter_type_widget.dart';

import '../../viewmodel/cubit.dart';
import '../../viewmodel/state.dart';

class CustomDrawerWidget extends StatelessWidget {
  const CustomDrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: BlocProvider.value(
        value: getIt<HomeCubit>(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).primaryColor),
              child: Center(
                child: Text(
                  AppStrings.appTitle,
                  style: Theme.of(
                    context,
                  ).textTheme.headlineMedium?.copyWith(color: Colors.white),
                ),
              ),
            ),
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                return Expanded(
                  child: ListView(
                    padding: EdgeInsets.all(8),
                    physics: BouncingScrollPhysics(),
                    children: [
                      Text(
                        "Task Type",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      FilterTypeWidget(
                        selectedItem: HomeCubit.get(context).selectedFilterType,
                        types: ['Work', 'Personal'],
                        onChanged: (value) {
                          HomeCubit.get(
                            context,
                          ).changeSelectedFilterType(value);
                        },
                      ),
                      SizedBox(height: 16),
                      Text(
                        "Creation date",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      FilterTypeWidget(
                        selectedItem: HomeCubit.get(context).ascending,
                        types: ['Ascending', 'Descending'],
                        onChanged: (value) {
                          HomeCubit.get(context).sortByDate( value);
                        },
                      ),
                      SizedBox(height: 16),
                      Text(
                        "Task status",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      FilterTypeWidget(
                        selectedItem: HomeCubit.get(context).selectedFilterStatus,
                        types: ['Completed', 'Not Completed'],
                        onChanged: (value) {
                          HomeCubit.get(context).changeSelectedFilterStatus(value);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
