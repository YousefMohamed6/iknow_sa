import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/widgets/dialogs/delete_student_dialog.dart';
import 'package:iknow/features/parent/presentation/widgets/custom_navigation_button.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';
import 'package:iknow/features/student_data/presentation/views/edit_exam_date_view.dart';
import 'package:iknow/features/student_data/presentation/views/student_form_view.dart';
import 'package:iknow/features/student_data/presentation/views/student_tests_view.dart';
import 'package:iknow/l10n.dart';

class StudentSettings extends StatelessWidget {
  const StudentSettings({super.key});
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final cubit = context.watch<StudentDataCubit>();
    return BlocListener<StudentDataCubit, StudentDataState>(
      listener: (context, state) {
        if (state is Success<List<Student_Tests>>) {
          context.pushNamed(StudentTestsView.routeName, extra: state.data);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            appLocalizations.menuChoices,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 16.h),
          CustomNavigatorButton(
            title: appLocalizations.editPersonalInfo,
            onPressed: () {
              cubit.handleEditStudent();
              context.pushNamed(StudentFormView.routeName);
            },
          ),
          SizedBox(height: 16.h),
          CustomNavigatorButton(
            title: appLocalizations.viewPreviousExams,
            onPressed: () async {
              await cubit.fetchStudentTests();
            },
          ),
          SizedBox(height: 16.h),
          CustomNavigatorButton(
            title: appLocalizations.nextExamDate,
            onPressed: () {
              context.pushNamed(EditExamDateView.routeName);
            },
          ),
          SizedBox(height: 16.h),
          CustomNavigatorButton(
            title: appLocalizations.deleteChildAccount,
            buttonColor: Theme.of(context).brightness == Brightness.dark
                ? Theme.of(context).primaryColor
                : AppColors.errorColor,
            textColor: Theme.of(context).colorScheme.onPrimary,
            icon: Icon(
              Icons.arrow_forward_ios,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => BlocProvider.value(
                  value: cubit,
                  child: DeleteStudentDialog(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
