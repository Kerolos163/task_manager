import 'package:animated_switcher_plus/animated_switcher_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_strings.dart';
import '../../viewmodel/cubit.dart';

class CustomSwitcherWidget extends StatelessWidget {
  final HomeCubit homeCubit;
  const CustomSwitcherWidget({super.key, required this.homeCubit});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => homeCubit.toggleShowIsCompleted(),
      child: AnimatedSwitcherPlus.translationRight(
        duration: const Duration(milliseconds: 1000),
        child: homeCubit.showIsCompleted
            ? Container(
                key: const ValueKey(0),
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: Colors.green.withAlpha(30),
                  border: Border.all(color: Colors.green),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  AppStrings.completedTasks,
                  style: TextStyle(color: Colors.green),
                ),
              )
            : Container(
                key: const ValueKey(1),
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: Colors.red.withAlpha(30),
                  border: Border.all(color: Colors.red),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  AppStrings.notCompletedTasks,
                  style: TextStyle(color: Colors.red),
                ),
              ),
      ),
    );
  }
}
