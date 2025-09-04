import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/features/parent/domain/entites/student_data/student_data_model.dart';

class StudentDetailContainer extends StatelessWidget {
  const StudentDetailContainer({super.key, required this.studentData});
  final StudentDataModel studentData;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: studentData.color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(studentData.imageName),
          SizedBox(height: 8.h),
          Text(
            studentData.title,
            textAlign: TextAlign.center,
            softWrap: true,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            studentData.value,
            textAlign: TextAlign.center,
            softWrap: true,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
