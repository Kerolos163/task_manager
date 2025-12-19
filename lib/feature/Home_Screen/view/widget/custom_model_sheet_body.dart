import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_strings.dart';

import '../../../../core/utils/service_locator.dart';
import '../../viewmodel/cubit.dart';
import '../../viewmodel/state.dart';
import 'custom_switcher_widget.dart';

class CustomModelSheetBody extends StatelessWidget {
  const CustomModelSheetBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<HomeCubit>(),
      child: SizedBox(
        height: .75.sh,
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return ListView(
              padding: EdgeInsets.all(16.w),
              children: [
                TextField(
                  decoration: InputDecoration(hintText: AppStrings.taskTitle),
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: InputDecoration(
                    hintText: AppStrings.taskDescription,
                  ),
                  maxLines: 4,
                ),
                const SizedBox(height: 20),
                Align(
                  alignment: Alignment.topRight,
                  child: CustomSwitcherWidget(
                    homeCubit: HomeCubit.get(context),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
