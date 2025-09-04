import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/features/student_test/domain/repos/i_student_test_repo.dart';

class StartQuestionUseCase {
  final IStudentTestRepo _studentTestRepo;
  StartQuestionUseCase(this._studentTestRepo);
  Future<void> execute({
    required String questionSetId,
  }) async {
    final studentId = await SecureStorageService.instance
            .readSecureData(AppKeys.kStudentId) ??
        '';
    await _studentTestRepo.startTest(
      studentId: studentId,
      questionSetId: questionSetId,
    );
  }
}
