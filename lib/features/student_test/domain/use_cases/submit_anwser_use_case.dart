import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/extentions/letter_to_index.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/features/student_test/data/model/answer_model/answer_model.dart';
import 'package:iknow/features/student_test/domain/repos/i_student_test_repo.dart';

class SubmitAnswerUseCase {
  final IStudentTestRepo repo;
  SubmitAnswerUseCase(this.repo);
  Future<AnswerModel> execute({
    int? selectedAnswer,
    required String questionId,
  }) async {
    final studentId = await SecureStorageService.instance
            .readSecureData(AppKeys.kStudentId) ??
        '';
    AnswerModel answer = AnswerModel(
      questionId: questionId,
      selectedAnswer: selectedAnswer?.toLetter(),
      studentId: studentId,
    );
    await repo.submitAnswer(answer: answer);
    return answer;
  }
}
