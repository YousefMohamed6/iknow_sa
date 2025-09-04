import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/utils/constants/app_values.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_data/presentation/views/student_tests_data_view.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:intl/intl.dart';

class StudentTestItem extends StatelessWidget {
  const StudentTestItem({
    super.key,
    required this.test,
    required this.testName,
  });
  final Student_Tests test;
  final String testName;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(
          StudentTestsDataView.routeName,
          extra: test,
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: Colors.black12,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              AppImages.certificate,
              fit: BoxFit.fill,
              height: 28.h,
              width: 28.w,
            ),
            Text(
              testName,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              '${AppLocalizations.of(context)!.testDate} ${test.completedAt != null ? DateFormat(AppValues.dateFormat).format(test.completedAt!) : ''}',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Colors.black45,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
