import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iknow/core/enums/student/school_term.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';
import 'package:iknow/features/student_data/presentation/widgets/student_form/custom_menu_button.dart';
import 'package:iknow/generated/app_localizations.dart';

class TermMenu extends StatelessWidget {
  const TermMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StudentDataCubit>();
    return Expanded(
      child: BlocBuilder<StudentDataCubit, StudentDataState>(
        buildWhen: (previous, current) => current is Success<SchoolTerm>,
        builder: (context, state) {
          return CustomMenuButton(
            title: AppLocalizations.of(context)!.term,
            items: [
              PopupMenuItem(
                value: SchoolTerm.first,
                child: Text(
                  AppLocalizations.of(context)!.firstTerm,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              PopupMenuItem(
                value: SchoolTerm.second,
                child: Text(
                  AppLocalizations.of(context)!.secondTerm,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              PopupMenuItem(
                value: SchoolTerm.third,
                child: Text(
                  AppLocalizations.of(context)!.thirdTerm,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
            ],
            onSelected: (value) => cubit.selectTerm(value as SchoolTerm),
            value: cubit.studentTermController.text,
          );
        },
      ),
    );
  }
}
