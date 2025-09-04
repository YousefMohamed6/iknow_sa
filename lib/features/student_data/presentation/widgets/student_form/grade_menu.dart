import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iknow/features/student_data/data/model/grade_model/grade.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';
import 'package:iknow/features/student_data/presentation/widgets/student_form/custom_menu_button.dart';
import 'package:iknow/generated/app_localizations.dart';

class GradeMenu extends StatelessWidget {
  const GradeMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final cubit = context.read<StudentDataCubit>();
    return BlocBuilder<StudentDataCubit, StudentDataState>(
      buildWhen: (previous, current) => current is Success<Grades>,
      builder: (context, state) {
        return CustomMenuButton(
          title: AppLocalizations.of(context)!.grade,
          value: cubit.studentGradeController.text,
          onSelected: (value) => cubit.selectGrade(value),
          items: cubit.grades
              .map(
                (e) => PopupMenuItem<Grades>(
                  value: e,
                  child: Text(
                    isArabic ? e.arabicName : e.englishName,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }
}
