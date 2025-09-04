import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/features/student_home/presentation/views/custom_student_onboard.dart';
import 'package:iknow/features/student_home/presentation/views/student_home_view.dart';
import 'package:iknow/features/student_test/presentation/views/result_screen.dart';
import 'package:iknow/generated/app_localizations.dart';

class StudentOnboardFinshedTest extends StatelessWidget {
  const StudentOnboardFinshedTest({super.key});
  static const routeName = '/student/onboard-finshed-test';
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return CustomStudentOnboard(
      imagePath: AppImages.testResult,
      title: appLocalizations.testCompleted,
      subTitle: appLocalizations.testCompletedSubTitle,
      buttonText: appLocalizations.viewResult,
      onPressed: () => context.goNamed(
        StudentResultScreen.routeName,
        extra: GoRouterState.of(context).extra,
      ),
      onSkip: () => context.goNamed(StudentHomeView.routeName),
    );
  }
}
