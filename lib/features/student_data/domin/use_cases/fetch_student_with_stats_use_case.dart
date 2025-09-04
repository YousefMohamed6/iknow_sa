import 'package:flutter/material.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/features/student_data/data/model/student_dashboard/student_with_stats.dart';
import 'package:iknow/features/student_data/domin/repos/i_student_data_repo.dart';

class FetchStudentWithStatsUseCase {
  final IStudentDataRepo _studentDataRepo;
  FetchStudentWithStatsUseCase(this._studentDataRepo);
  Future<StudentWithStats> execute({required String studentId}) async {
    final context = AppRouter.navigationKey.currentContext!;
    final lang = Localizations.localeOf(context).languageCode;
    return await _studentDataRepo.fetchStudentDashboard(
      studentId: studentId,
      lang: lang,
    );
  }
}
