import 'dart:typed_data';

import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';
import 'package:iknow/features/student_data/data/model/grade_model/grade.dart';
import 'package:iknow/features/student_data/data/model/student_dashboard/student_with_stats.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_lessons/data/model/chat_sessions/chat_session.dart';
import 'package:iknow/features/student_lessons/data/model/message_evaluations/message_evaluations.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';

abstract interface class IStudentLessonRepo {
  Future<List<Books>> getUnitsUseId({required String subjectId});
  Future<List<Books>> getAllUnits();
  Future<List<Chat_Sessions>> fetchAllChat({required String studentId});
  Future<StudentWithStats> getStudentProfile({
    required String studentId,
    required String lang,
  });
  Future<Grades> getGrade(String gradeId);
  Future<Parents> fetchParentData(String parentFirebaseUid);
  Future<Subscriptions> fetchParentSubscription(String parentId);
  Future<List<Subjects>> fetchSubjects({required String gradeId});
  Future<List<Student_Tests>> fetchStudentTests({required String studentId});
  Future<Uint8List> textToSpeech({required String text});
  Future<void> sendFeedback({required Message_Evaluations messageEvaluations});
}
