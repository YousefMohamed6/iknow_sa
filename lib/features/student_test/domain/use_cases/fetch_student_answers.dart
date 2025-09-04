import 'package:iknow/features/student_test/data/model/student_answer/student_answer.dart';
import 'package:iknow/features/student_test/domain/repos/i_student_test_repo.dart';

class FetchStudentAnswersUseCase {
  final IStudentTestRepo studentTestRepo;
  FetchStudentAnswersUseCase(this.studentTestRepo);

  Future<List<Student_Answers>> execute({
    required String studentId,
    required String questionSetId,
  }) async => await studentTestRepo.fetchStudentAnswers(
    studentId: studentId,
    questionSetId: questionSetId,
  );
}
