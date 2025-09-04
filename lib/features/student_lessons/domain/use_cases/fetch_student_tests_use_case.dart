import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_lessons/domain/repos/i_student_lesson_repo.dart';

class FetchAllStudentTestsUseCase {
  final IStudentLessonRepo _repo;
  FetchAllStudentTestsUseCase(this._repo);
  Future<List<Student_Tests>> execute() async {
    final studentId = await SecureStorageService.instance
            .readSecureData(AppKeys.kStudentId) ??
        '';
    return _repo.fetchStudentTests(studentId: studentId);
  }
}
