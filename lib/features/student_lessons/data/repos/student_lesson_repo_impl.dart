import 'dart:typed_data';

import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/data/remote_data_source/database_functions.dart';
import 'package:iknow/core/data/remote_data_source/database_keys.dart';
import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';
import 'package:iknow/features/student_data/data/model/grade_model/grade.dart';
import 'package:iknow/features/student_data/data/model/student_dashboard/student_with_stats.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_lessons/data/model/chat_sessions/chat_session.dart';
import 'package:iknow/features/student_lessons/data/model/message_evaluations/message_evaluations.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_lessons/domain/repos/i_student_lesson_repo.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StudentLessonRepoImpl implements IStudentLessonRepo {
  final IConnection connection;
  StudentLessonRepoImpl({required this.connection});

  @override
  Future<List<Books>> getUnitsUseId({required String subjectId}) async {
    final data = await connection.fetchList<Books>(
      column: DatabaseKeys.subjectId,
      value: subjectId,
    );
    return data.map((e) => Books.fromJson(e)).toList();
  }

  @override
  Future<List<Books>> getAllUnits() async {
    final data = await connection.fetchAll<Books>();
    return data.map((e) => Books.fromJson(e)).toList();
  }

  @override
  Future<List<Chat_Sessions>> fetchAllChat({required String studentId}) async {
    final response = await connection.fetchList<Chat_Sessions>(
      column: DatabaseKeys.userId,
      value: studentId,
    );
    return response.map((e) => Chat_Sessions.fromJson(e)).toList();
  }

  @override
  Future<Grades> getGrade(String gradeId) async {
    final response = await connection.fetch<Grades>(
      column: DatabaseKeys.uniqueId,
      value: gradeId,
    );
    return Grades.fromJson(response);
  }

  @override
  Future<StudentWithStats> getStudentProfile({
    required String studentId,
    required String lang,
  }) async {
    final response = await Supabase.instance.client
        .rpc(
          DatabaseFunctions.studentDashboardInfoFn,
          params: {
            DatabaseKeys.studentUuid: studentId,
            DatabaseKeys.lang: lang,
          },
        )
        .select()
        .single();
    return StudentWithStats.fromJson(response);
  }

  @override
  Future<List<Subjects>> fetchSubjects({required String gradeId}) async {
    final response = await connection.fetchList<Subjects>(
      column: DatabaseKeys.gradeId,
      value: gradeId,
    );
    return response.map((e) => Subjects.fromJson(e)).toList();
  }

  @override
  Future<List<Student_Tests>> fetchStudentTests({
    required String studentId,
  }) async {
    final response = await connection.fetchList<Student_Tests>(
      column: DatabaseKeys.studentId,
      value: studentId,
    );
    return response.map((e) => Student_Tests.fromJson(e)).toList();
  }

  @override
  Future<Parents> fetchParentData(String parentFirebaseUid) async {
    final response = await connection.fetch<Parents>(
      column: DatabaseKeys.firebaseUid,
      value: parentFirebaseUid,
    );
    return Parents.fromJson(response);
  }

  @override
  Future<Subscriptions> fetchParentSubscription(String parentId) async {
    final data = await Supabase.instance.client
        .rpc(
          DatabaseFunctions.getActiveSubscriptionFn,
          params: {DatabaseKeys.pParentId: parentId},
        )
        .single();
    return Subscriptions.fromJson(data);
  }

  @override
  Future<Uint8List> textToSpeech({required String text}) async {
    final response = await Supabase.instance.client.functions.invoke(
      DatabaseFunctions.textToSpeechFn,
      body: {DatabaseKeys.text: text},
    );
    return response.data;
  }

  @override
  Future<void> sendFeedback({
    required Message_Evaluations messageEvaluations,
  }) async {
    await connection.add<Message_Evaluations>(messageEvaluations);
  }
}
