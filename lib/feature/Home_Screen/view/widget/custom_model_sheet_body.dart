import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/service_locator.dart';
import '../../model/task_model.dart';
import '../../viewmodel/cubit.dart';
import '../../viewmodel/state.dart';
import 'custom_switcher_widget.dart';

class CustomModelSheetBody extends StatefulWidget {
  const CustomModelSheetBody({super.key, this.taskModel});
  final TaskModel? taskModel;

  @override
  State<CustomModelSheetBody> createState() => _CustomModelSheetBodyState();
}

class _CustomModelSheetBodyState extends State<CustomModelSheetBody> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late GlobalKey<FormState> _formKey;
  @override
  void initState() {
    titleController = TextEditingController(
      text: widget.taskModel?.title ?? '',
    );
    descriptionController = TextEditingController(
      text: widget.taskModel?.description ?? '',
    );
    getIt<HomeCubit>().showIsCompleted = widget.taskModel?.isCompleted ?? false;
    getIt<HomeCubit>().selectedValue =
        widget.taskModel?.type ?? getIt<HomeCubit>().selectedValue;
    _formKey = GlobalKey<FormState>();
    super.initState();
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<HomeCubit>(),
      child: SizedBox(
        height: .65.sh,
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return Form(
              key: _formKey,
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.all(16.w),
                      children: [
                        TextFormField(
                          controller: titleController,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(color: Colors.black),
                          decoration: InputDecoration(
                            hintText: AppStrings.taskTitle,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppStrings.taskTitleError;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: descriptionController,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(color: Colors.black),
                          decoration: InputDecoration(
                            hintText: AppStrings.taskDescription,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppStrings.taskDescriptionError;
                            }
                            return null;
                          },
                          maxLines: 4,
                        ),
                        SizedBox(height: 12),
                        DropdownButton<String>(
                          value: HomeCubit.get(context).selectedValue,
                          items: [
                            ...HomeCubit.get(context).taskTypes.map(
                              (type) => DropdownMenuItem(
                                value: type,
                                child: Text(
                                  type,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(color: Colors.black),
                                ),
                              ),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              HomeCubit.get(context).changeSelectedValue(value);
                            }
                          },
                        ),
                        const SizedBox(height: 20),
                        Align(
                          alignment: Alignment.topRight,
                          child: CustomSwitcherWidget(
                            homeCubit: HomeCubit.get(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => widget.taskModel != null
                        ? editTask(context: context)
                        : saveTask(context: context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      minimumSize: Size(0.9.sw, 50.h),
                    ),
                    child: Text(
                      widget.taskModel != null
                          ? AppStrings.editTask
                          : AppStrings.save,
                    ),
                  ),
                  SizedBox(height: 24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void saveTask({required BuildContext context}) {
    if (_formKey.currentState!.validate()) {
      HomeCubit.get(context).addTask(
        task: TaskModel(
          title: titleController.text.trim(),
          description: descriptionController.text.trim(),
          isCompleted: HomeCubit.get(context).showIsCompleted,
          createdAt: DateTime.now(),
          type: HomeCubit.get(context).selectedValue,
        ),
      );
      Navigator.pop(context);
    }
  }

  void editTask({required BuildContext context}) {
    if (_formKey.currentState!.validate()) {
      HomeCubit.get(context).updateTask(
        taskModel: TaskModel(
          id: widget.taskModel!.id,
          title: titleController.text.trim(),
          description: descriptionController.text.trim(),
          isCompleted: HomeCubit.get(context).showIsCompleted,
          createdAt: DateTime.parse(widget.taskModel!.createdAt.toString()),
          type: HomeCubit.get(context).selectedValue,
        ),
      );
      Navigator.pop(context);
    }
  }
}
