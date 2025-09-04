import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/features/parent/domain/entites/student_data/student_data_model.dart';
import 'package:iknow/features/student_data/presentation/widgets/student_profile/student_detail_container.dart';

class StudentDataRow extends StatelessWidget {
  const StudentDataRow({
    super.key,
    required this.first,
    required this.last,
  });
  final StudentDataModel first;
  final StudentDataModel last;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: StudentDetailContainer(
            studentData: first,
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: StudentDetailContainer(
            studentData: last,
          ),
        ),
      ],
    );
  }
}
