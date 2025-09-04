import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/features/student_test/data/model/student_answer/student_answer.dart';
import 'package:iknow/features/student_test/domain/repos/i_student_test_repo.dart';

class FetchCorrectionUseCase {
  final IStudentTestRepo _studentTestRepo;
  FetchCorrectionUseCase(this._studentTestRepo);
  Future<List<Student_Answers>> execute({
    required String questionSetId,
  }) async {
    final studentId = await SecureStorageService.instance
            .readSecureData(AppKeys.kStudentId) ??
        '';
    return await _studentTestRepo.fetchStudentAnswers(
      studentId: studentId,
      questionSetId: questionSetId,
    );
  }
}
