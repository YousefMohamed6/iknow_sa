import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';
import 'package:iknow/features/student_data/presentation/widgets/student_form/custom_menu_button.dart';
import 'package:iknow/generated/app_localizations.dart';

class AgeMenu extends StatelessWidget {
  const AgeMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StudentDataCubit>();
    return BlocBuilder<StudentDataCubit, StudentDataState>(
      buildWhen: (previous, current) => current is Success<int>,
      builder: (context, state) {
        return Expanded(
          child: CustomMenuButton(
            title: AppLocalizations.of(context)!.age,
            value: cubit.studentAgeController.text,
            items: List.generate(
              13,
              (index) => PopupMenuItem(
                value: index + 6,
                child: Text(
                  "${(index + 6).toString().padLeft(2, '0')} ${index + 6 > 10 ? AppLocalizations.of(context)!.year : AppLocalizations.of(context)!.years}",
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
            ),
            onSelected: (value) => cubit.selectAge(value.toString()),
          ),
        );
      },
    );
  }
}
