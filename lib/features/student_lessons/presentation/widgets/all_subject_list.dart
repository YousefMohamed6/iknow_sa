import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';
import 'package:iknow/features/student_home/presentation/views/choose_subject_view.dart';

class AllSubjectsList extends StatelessWidget {
  const AllSubjectsList({super.key, required this.selectedSubject});
  final ValueNotifier<Subjects?> selectedSubject;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StudentLessonsCubit>();
    return SubjectsListView(
      subjects: cubit.subjects,
      onSelected: (Subjects subject) {
        selectedSubject.value = subject;
      },
      selectedSubject: selectedSubject,
    );
  }
}
