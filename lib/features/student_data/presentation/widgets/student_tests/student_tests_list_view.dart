import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/extentions/test_name.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_data/presentation/widgets/student_tests/student_test_item.dart';

class StudentTestsListView extends StatelessWidget {
  const StudentTestsListView({
    super.key,
    required this.studentTests,
  });

  final List<Student_Tests> studentTests;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
      itemCount: studentTests.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8.w,
        mainAxisSpacing: 16.h,
      ),
      itemBuilder: (context, index) {
        return StudentTestItem(
          test: studentTests[index],
          testName: index.testName(),
        );
      },
    );
  }
}
