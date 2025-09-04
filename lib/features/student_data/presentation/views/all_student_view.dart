import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';
import 'package:iknow/features/student_data/data/model/student_with_classification_model/student_with_classification.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';
import 'package:iknow/features/student_data/presentation/views/student_form_view.dart';
import 'package:iknow/features/student_data/presentation/views/student_profile.dart';
import 'package:iknow/features/student_data/presentation/widgets/student_item.dart';
import 'package:iknow/l10n.dart';

class AllStudentView extends StatelessWidget {
  const AllStudentView({super.key, required this.students});
  final List<StudentWithClassification> students;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return BlocListener<StudentDataCubit, StudentDataState>(
      listener: (context, state) {
        if (state is Success<Students>) {
          context.pushNamed(StudentProfile.routeName);
        }
      },
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(appLocalizations.addedStudentsList),
                  SizedBox(
                    width: size.width * 0.35,
                    child: CustomButton(
                      prefixIcon: Icons.add,
                      iconColor: theme.colorScheme.primary,
                      text: appLocalizations.addMore,
                      buttonColor: theme.colorScheme.secondary,
                      textColor: theme.colorScheme.primary,
                      onPressed: () {
                        context.read<StudentDataCubit>()
                          ..isAdding = true
                          ..clear();
                        context.pushNamed(StudentFormView.routeName);
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              Flexible(
                child: SizedBox(
                  height: size.height * 0.65,
                  width: size.width,
                  child: ListView.separated(
                    separatorBuilder: (_, index) => SizedBox(width: 16.w),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (_, index) =>
                        StudentItem(student: students[index]),
                    itemCount: students.length,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
