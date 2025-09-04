import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/features/student_test/presentation/views/student_classification_view.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';
import 'package:iknow/features/student_home/presentation/views/choose_subject_view.dart';
import 'package:iknow/features/student_home/presentation/views/custom_student_onboard.dart';
import 'package:iknow/l10n.dart';

class StudentOnBoardingTest extends StatelessWidget {
  const StudentOnBoardingTest({super.key});
  static const routeName = '/student/onboardTest';

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return CustomStudentOnboard(
      imagePath: AppImages.studentOnBoardTest,
      title: appLocalizations.studentOnboardingTestTitle,
      subTitle: appLocalizations.studentOnboardingTestSubtitle,
      buttonText: appLocalizations.startTest,
      onPressed: () {
        final subjects = GoRouterState.of(context).extra as List<Subjects>;
        final queryParameters = GoRouterState.of(context).uri.queryParameters;
        context.pushNamed(
          ChooseSubjectView.routeName,
          extra: subjects,
          queryParameters: queryParameters,
        );
      },
      onSkip: () async {
        context.pushNamed(StudentClassificationView.routeName);
      },
    );
  }
}
