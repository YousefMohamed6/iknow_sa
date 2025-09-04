import 'package:iknow/features/student_test/data/model/ai_generated_questions.dart';
import 'package:iknow/features/student_test/domain/repos/i_student_test_repo.dart';

class FetchQuetionsUseCase {
  final IStudentTestRepo _studentRepo;
  FetchQuetionsUseCase(this._studentRepo);
  Future<List<Ai_Generated_Questions>> execute(
          {required String bookId}) async =>
      await _studentRepo.fetchQuestions(bookId: bookId);
}
