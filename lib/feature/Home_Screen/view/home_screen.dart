import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/app_strings.dart';
import '../../../core/utils/service_locator.dart';
import '../viewmodel/cubit.dart';
import '../viewmodel/state.dart';
import 'widget/custom_floating_action_button.dart';
import 'widget/custom_model_sheet_body.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<HomeCubit>(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: Text(AppStrings.welcomeMessage)),
            body: const Center(child: Text(AppStrings.welcomeMessage)),
            floatingActionButton: CustomFloatingActionButton(
              onPressed: () => showModalBottomSheet(
                context: context,
                showDragHandle: true,
                isScrollControlled: true,
                useSafeArea: true,
                backgroundColor: Colors.white,
                builder: (context) => CustomModelSheetBody(),
              ),
            ),
          );
        },
      ),
    );
  }
}
