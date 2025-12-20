import 'package:flutter/material.dart';

import '../../../../core/utils/service_locator.dart';
import '../../viewmodel/cubit.dart';

class PercentageWidget extends StatelessWidget {
  const PercentageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircularProgressIndicator(
          value: getIt<HomeCubit>().percent,
          backgroundColor: Theme.of(context).colorScheme.secondary,
          valueColor: AlwaysStoppedAnimation<Color>(
            Theme.of(context).colorScheme.primary,
          ),
          strokeWidth: 4,
        ),
        Positioned.fill(
          child: Center(
            child: Text(
              '${(getIt<HomeCubit>().percent * 100).toStringAsFixed(0)}%',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
