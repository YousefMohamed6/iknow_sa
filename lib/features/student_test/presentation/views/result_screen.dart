import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/features/parent/domain/entites/student_data/student_data_model.dart';
import 'package:iknow/features/student_data/presentation/widgets/student_profile/student_data_row.dart';
import 'package:iknow/features/student_home/presentation/views/student_home_view.dart';
import 'package:iknow/features/student_test/presentation/manager/student_test_cubit.dart';
import 'package:iknow/features/student_test/presentation/views/correction_view.dart';
import 'package:iknow/features/student_test/presentation/widgets/chart_widget.dart';
import 'package:iknow/generated/app_localizations.dart';

class StudentResultScreen extends StatelessWidget {
  const StudentResultScreen({super.key});
  static const String routeName = '/student/testResult';
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final appLocalizations = AppLocalizations.of(context)!;
    final cubit = context.read<StudentTestCubit>();
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
        child: SafeArea(
          child: Column(
            children: [
              Spacer(),
              ChartWidget(
                percentage: cubit.correctAnswersCount / cubit.quetions.length,
              ),
              SizedBox(height: 16.h),
              StudentDataRow(
                first: StudentDataModel(
                  imageName: AppImages.resultOfLastExam,
                  color: Theme.of(context).colorScheme.primary,
                  title: appLocalizations.questionsCount,
                  value: cubit.quetions.length.toString().padLeft(2, '0'),
                ),
                last: StudentDataModel(
                  imageName: AppImages.falseIcon,
                  color: AppColors.purpleColor,
                  title: appLocalizations.wrongQuestionsCount,
                  value: cubit.wrongAnswersCount.toString().padLeft(2, '0'),
                ),
              ),
              SizedBox(height: 16.h),
              StudentDataRow(
                first: StudentDataModel(
                  imageName: AppImages.trueIcon,
                  color: AppColors.successColor,
                  title: appLocalizations.correctQuestionsCount,
                  value: cubit.correctAnswersCount.toString().padLeft(2, '0'),
                ),
                last: StudentDataModel(
                  imageName: AppImages.pauseIcon,
                  color: AppColors.yellowColor,
                  title: appLocalizations.skippedQuestionsCount,
                  value: cubit.skippedAnswersCount.toString().padLeft(2, '0'),
                ),
              ),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: CustomButton(
                      text: appLocalizations.viewCorrection,
                      onPressed: () => context.pushNamed(
                        CorrectionView.routeName,
                        extra: cubit.questionSetId,
                      ),
                      textColor: Theme.of(context).colorScheme.onSecondary,
                      buttonColor: Theme.of(context).colorScheme.secondary,
                      prefixIcon: Icons.assignment_outlined,
                      iconColor: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: CustomButton(
                      text: appLocalizations.mainPage,
                      onPressed: () =>
                          context.goNamed(StudentHomeView.routeName),
                      textColor: Theme.of(context).colorScheme.onSecondary,
                      buttonColor: Theme.of(context).colorScheme.secondary,
                      prefixIcon: Icons.home_outlined,
                      iconColor: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
