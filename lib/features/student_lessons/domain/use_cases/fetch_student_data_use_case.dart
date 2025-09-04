import 'package:flutter/widgets.dart';
import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/features/student_data/data/model/student_dashboard/student_with_stats.dart';
import 'package:iknow/features/student_lessons/domain/repos/i_student_lesson_repo.dart';

class FetchStudentAccountUseCase {
  final IStudentLessonRepo _repo;
  FetchStudentAccountUseCase(this._repo);

  Future<StudentWithStats> execute() async {
    final context = AppRouter.navigationKey.currentContext;
    final lang = Localizations.localeOf(context!).languageCode;
    final studentId = await SecureStorageService.instance
            .readSecureData(AppKeys.kStudentId) ??
        '';
    return _repo.getStudentProfile(studentId: studentId, lang: lang);
  }
}
