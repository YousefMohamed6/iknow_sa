import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/features/student_data/data/model/student_with_classification_model/student_with_classification.dart';
import 'package:iknow/features/student_data/domin/repos/i_student_data_repo.dart';

class FetchAllStudents {
  final IStudentDataRepo _studentDataRepo;
  FetchAllStudents(this._studentDataRepo);

  Future<List<StudentWithClassification>> execute() async {
    final coxtent = AppRouter.navigationKey.currentContext!;
    final lang = Localizations.localeOf(coxtent).languageCode;
    return await _studentDataRepo.getStudents(
      lang: lang,
      parentId: FirebaseAuth.instance.currentUser?.uid ?? '',
    );
  }
}
