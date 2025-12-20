import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task_manager/feature/Home_Screen/model/task_model.dart';
import '../../../../core/utils/app_strings.dart';

import '../../viewmodel/cubit.dart';

class CustomTaskWidget extends StatelessWidget {
  final int index;
  final HomeCubit homeCubit;
  final bool isCompleted;
  final TaskModel task;
  const CustomTaskWidget({
    super.key,
    required this.index,
    required this.homeCubit,
    required this.isCompleted,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: isCompleted
                ? Theme.of(context).primaryColor
                : Theme.of(context).colorScheme.primaryContainer,
          ),

          height: index.isEven ? 250 : 300,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                task.title,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              SizedBox(height: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    task.description,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: isCompleted
                          ? Theme.of(context).primaryColor
                          : Theme.of(context).colorScheme.primaryContainer,
                    ),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              SizedBox(height: 8),
              Text(
                DateFormat(
                  'EEEE, MMM d, yyyy',
                ).format(task.createdAt),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),

        Positioned(
          top: -5,
          right: -5,
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              onPressed: () => deleteMethod(context, homeCubit),
              icon: Icon(Icons.delete, size: 24, color: Colors.red),
            ),
          ),
        ),
      ],
    );
  }

  void deleteMethod(context, HomeCubit homeCubit) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          AppStrings.deleteTask,
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: Colors.red),
        ),
        content: Text(
          AppStrings.deleteTaskConfirmation,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: Colors.black),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () async {
              await homeCubit.deleteTask(taskModel: task);
              if (context.mounted) {
                Navigator.of(context).pop();
              }
            },
            child: Text(AppStrings.delete, style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
