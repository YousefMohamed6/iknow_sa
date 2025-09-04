import 'package:flutter/material.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/core/widgets/empty_widget.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_data/presentation/widgets/student_tests/student_tests_list_view.dart';
import 'package:iknow/generated/app_localizations.dart';

class StudentTestsView extends StatelessWidget {
  const StudentTestsView({super.key, required this.studentTests});
  static const routeName = '/student-tests';
  final List<Student_Tests> studentTests;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          AppLocalizations.of(context)!.previousTests,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        actions: [CustomBackButton()],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: studentTests.isEmpty ? 0 : 1,
          children: [
            EmptyWidget(
              imagePath: AppImages.testIcon,
              height: size.height * 0.15,
              width: size.width * 0.35,
              title: AppLocalizations.of(context)!.emptyStudentTests,
              message: AppLocalizations.of(context)!.emptyStudentTestsMessage,
            ),
            StudentTestsListView(studentTests: studentTests)
          ],
        ),
      ),
    );
  }
}
