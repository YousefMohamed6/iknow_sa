import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/widgets/custom_container.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart'
    show ParentCubit;
import 'package:iknow/features/student_data/data/model/student_with_classification_model/student_with_classification.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';
import 'package:iknow/features/student_data/presentation/views/all_student_view.dart';
import 'package:iknow/features/student_data/presentation/views/empty_students_view.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class StudentView extends StatefulWidget {
  const StudentView({super.key});
  static const routeName = '/students';

  @override
  State<StudentView> createState() => _StudentViewState();
}

class _StudentViewState extends State<StudentView> {
  @override
  void initState() {
    super.initState();
    context.read<StudentDataCubit>()
      ..fetchParentMaxStudents()
      ..fetchStudents()
      ..fetchGrades();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: BlocBuilder<StudentDataCubit, StudentDataState>(
            buildWhen: (previous, current) =>
                current is Loading<List<StudentWithClassification>> ||
                current is Success<List<StudentWithClassification>> ||
                current is Empty<List<StudentWithClassification>> ||
                current is Error<List<StudentWithClassification>>,
            builder: (context, state) {
              if (state is Loading<List<StudentWithClassification>>) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is Empty<List<StudentWithClassification>>) {
                return EmptyStudentsView();
              }
              if (state is Success<List<StudentWithClassification>>) {
                return Column(
                  children: [
                    CustomContainer(
                      title: AppLocalizations.of(context)!.pressLong,
                      color: isDarkMode
                          ? theme.colorScheme.primary
                          : AppColors.yellowColor,
                    ),
                    SizedBox(height: 16.h),
                    Flexible(child: AllStudentView(students: state.data)),
                    SizedBox(height: 16.h),
                    Text(
                      AppLocalizations.of(context)!.supscriptionDetails,
                      style: theme.textTheme.titleMedium,
                      textAlign: TextAlign.start,
                    ),
                    SizedBox(height: 16.h),
                    LinearPercentIndicator(
                      lineHeight: 12.h,
                      barRadius: Radius.circular(8.r),
                      percent: getSubscriptionPercent(context),
                      backgroundColor: Colors.green,
                      progressColor: Color(0xffEDEDED),
                    ),
                    SizedBox(height: 16.h),
                  ],
                );
              }
              return EmptyStudentsView();
            },
          ),
        ),
      ),
    );
  }

  double getSubscriptionPercent(BuildContext context) {
    final cubit = context.watch<ParentCubit>();
    final subscription = cubit.subscription;
    final now = DateTime.now();
    if (subscription == null) return 0.5;
    final precent =
        now.difference(subscription.endDate).inDays /
        subscription.startDate.difference(subscription.endDate).inDays;
    return precent;
  }
}
