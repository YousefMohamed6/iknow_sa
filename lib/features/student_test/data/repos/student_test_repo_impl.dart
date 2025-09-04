import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/data/remote_data_source/database_functions.dart';
import 'package:iknow/core/data/remote_data_source/database_keys.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_test/data/model/ai_generated_questions.dart';
import 'package:iknow/features/student_test/data/model/answer_model/answer_model.dart';
import 'package:iknow/features/student_test/data/model/question_sets/question_sets.dart';
import 'package:iknow/features/student_test/data/model/student_answer/student_answer.dart';
import 'package:iknow/features/student_test/domain/repos/i_student_test_repo.dart';
import 'package:ntp/ntp.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StudentTestRepoImpl implements IStudentTestRepo {
  final IConnection connection;
  StudentTestRepoImpl({required this.connection});
  @override
  Future<List<Ai_Generated_Questions>> fetchQuestions({
    required String bookId,
  }) async {
    final sets = await connection.fetch<Question_Sets>(
      column: DatabaseKeys.unitId,
      value: bookId,
    );
    final questionSet = Question_Sets.fromJson(sets);
    final data = await connection.fetchList<Ai_Generated_Questions>(
      column: DatabaseKeys.questionSetId,
      value: questionSet.id,
    );
    return data.map((e) => Ai_Generated_Questions.fromJson(e)).toList();
  }

  @override
  Future<void> startTest({
    required String studentId,
    required String questionSetId,
  }) async {
    final now = await NTP.now();
    await Supabase.instance.client.from(Student_Tests.tableName).insert({
      DatabaseKeys.studentId: studentId,
      DatabaseKeys.questionSetId: questionSetId,
      DatabaseKeys.startedAt: now.toIso8601String(),
    });
  }

  @override
  Future<void> submitAnswer({required AnswerModel answer}) async {
    await Supabase.instance.client.rpc(
      DatabaseFunctions.submitAnswerFn,
      params: answer.toJson(),
    );
  }

  @override
  Future<void> submitResult({required Student_Tests test}) async {
    await connection.add<Student_Tests>(test);
  }

  @override
  Future<List<Student_Answers>> fetchStudentAnswers({
    required String studentId,
    required String questionSetId,
  }) async {
    final data = await Supabase.instance.client
        .from(Student_Answers.tableName)
        .select()
        .eq(DatabaseKeys.studentId, studentId)
        .eq(DatabaseKeys.questionSetId, questionSetId);
    return data.map((e) => Student_Answers.fromJson(e)).toList();
  }

  @override
  Future<List<Ai_Generated_Questions>> fetchStudentQuestions({
    required String questionSetId,
  }) async {
    final data = await connection.fetchList<Ai_Generated_Questions>(
      column: DatabaseKeys.questionSetId,
      value: questionSetId,
    );
    return data.map((e) => Ai_Generated_Questions.fromJson(e)).toList();
  }
}
