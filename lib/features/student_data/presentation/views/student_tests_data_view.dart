import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/features/parent/domain/entites/student_data/student_data_model.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_data/presentation/widgets/student_profile/student_data_row.dart';
import 'package:iknow/features/student_test/presentation/views/correction_view.dart';
import 'package:iknow/features/student_test/presentation/widgets/chart_widget.dart';
import 'package:iknow/generated/app_localizations.dart';

class StudentTestsDataView extends StatelessWidget {
  const StudentTestsDataView({super.key, required this.studentTests});
  final Student_Tests studentTests;
  static const routeName = '/student-tests-data';
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          '',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        actions: [
          CustomBackButton(),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          child: Column(
            children: [
              ChartWidget(
                percentage: (studentTests.correctAnswers ?? 0) /
                    (studentTests.totalQuestions ?? 0),
              ),
              SizedBox(height: 16.h),
              StudentDataRow(
                first: StudentDataModel(
                  imageName: AppImages.resultOfLastExam,
                  color: Theme.of(context).colorScheme.primary,
                  title: appLocalizations.questionsCount,
                  value: studentTests.totalQuestions.toString().padLeft(2, '0'),
                ),
                last: StudentDataModel(
                  imageName: AppImages.falseIcon,
                  color: AppColors.purpleColor,
                  title: appLocalizations.wrongQuestionsCount,
                  value: studentTests.incorrectAnswers.toString().padLeft(2, '0'),
                ),
              ),
              SizedBox(height: 16.h),
              StudentDataRow(
                first: StudentDataModel(
                  imageName: AppImages.trueIcon,
                  color: AppColors.successColor,
                  title: appLocalizations.correctQuestionsCount,
                  value: studentTests.correctAnswers.toString().padLeft(2, '0'),
                ),
                last: StudentDataModel(
                  imageName: AppImages.pauseIcon,
                  color: AppColors.yellowColor,
                  title: appLocalizations.skippedQuestionsCount,
                  value: studentTests.skippedQuestions.toString().padLeft(2, '0'),
                ),
              ),
              Spacer(),
              CustomButton(
                text: appLocalizations.viewCorrection,
                onPressed: () => context.pushNamed(
                  CorrectionView.routeName,
                  extra: studentTests.questionSetId,
                ),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
