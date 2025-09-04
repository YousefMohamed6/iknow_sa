import 'package:iknow/features/student_test/data/model/ai_generated_questions.dart';
import 'package:iknow/features/student_test/domain/repos/i_student_test_repo.dart';

class FetchStudentQuestionsUseCase {
  final IStudentTestRepo studentTestRepo;

  FetchStudentQuestionsUseCase(this.studentTestRepo);
  Future<List<Ai_Generated_Questions>> execute({
    required String questionSetId,
  }) async {
    return await studentTestRepo.fetchStudentQuestions(
      questionSetId: questionSetId,
    );
  }
}
