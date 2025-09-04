import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_test/data/model/ai_generated_questions.dart';
import 'package:iknow/features/student_test/data/model/answer_model/answer_model.dart';
import 'package:iknow/features/student_test/data/model/student_answer/student_answer.dart';

abstract interface class IStudentTestRepo {
  Future<List<Ai_Generated_Questions>> fetchQuestions({required String bookId});
  Future<void> startTest({
    required String studentId,
    required String questionSetId,
  });
  Future<void> submitAnswer({required AnswerModel answer});
  Future<void> submitResult({required Student_Tests test});
  Future<List<Ai_Generated_Questions>> fetchStudentQuestions({
    required String questionSetId,
  });
  Future<List<Student_Answers>> fetchStudentAnswers({
    required String studentId,
    required String questionSetId,
  });
}
