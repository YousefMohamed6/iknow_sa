import 'package:iknow/core/data/remote_data_source/database_keys.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';
import 'package:iknow/features/student_lessons/data/model/ai_answer_model/ai_answer_model.dart';
import 'package:iknow/features/student_lessons/data/model/chat_session_model/chat_session_model.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_lessons/domain/repos/i_student_lesson_repo.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StartNewChatUseCase {
  final IStudentLessonRepo repo;
  StartNewChatUseCase(this.repo);

  Future<AssistantAnswer> execute({
    required Students student,
    required Subjects subject,
    required Books unit,
    required String question,
     int? pageNumber,
  }) async {
    final grade = await repo.getGrade(student.gradeId);
    final newSession = ChatSessionModel(
      studentId: student.id,
      unitId: unit.id,
      pageNumber: pageNumber,
      question: question,
      subjectId: unit.subjectId,
      subjectName: subject.englishName,
      gradeId: student.gradeId,
      gradeName: grade.englishName,
    );
    final response = await Supabase.instance.client.functions.invoke(
      DatabaseKeys.chatWithPage,
      body: newSession.toJson(),
    );
    return AssistantAnswer.fromJson(response.data);
  }
}
