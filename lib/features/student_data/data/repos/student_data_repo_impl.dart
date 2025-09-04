import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/data/remote_data_source/database_functions.dart';
import 'package:iknow/core/data/remote_data_source/database_keys.dart';
import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/student_data/data/model/grade_model/grade.dart';
import 'package:iknow/features/student_data/data/model/scheduled_exams/scheduled_exams.dart';
import 'package:iknow/features/student_data/data/model/student_dashboard/student_with_stats.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_data/data/model/student_with_classification_model/student_with_classification.dart';
import 'package:iknow/features/student_data/domin/repos/i_student_data_repo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StudentDataRepoImpl implements IStudentDataRepo {
  final IConnection connection;

  StudentDataRepoImpl({required this.connection});
  @override
  Future<void> addStudent({required Students student}) async {
    await connection.add<Students>(student);
  }

  @override
  @override
  Future<List<StudentWithClassification>> getStudents({
    required String lang,
    required String parentId,
  }) async {
    final data = await Supabase.instance.client
        .rpc(
          DatabaseFunctions.getStudentsFn,
          params: {DatabaseKeys.lang: lang, DatabaseKeys.parentUid: parentId},
        )
        .select();
    return data.map((e) => StudentWithClassification.fromJson(e)).toList();
  }

  @override
  Future<void> removeStudent({required Students student}) async {
    await connection.delete<Students>(student.id);
  }

  @override
  Future<void> updateStudent({required Students student}) async {
    await connection.update<Students>(student);
  }

  @override
  Future<Parents> getParentData({required String email}) async {
    final data = await connection.fetch<Parents>(
      column: DatabaseKeys.email,
      value: email,
    );
    return Parents.fromJson(data);
  }

  @override
  Future<List<Student_Tests>> fetchStudentTests({
    required String studentId,
  }) async {
    final data = await connection.fetchList<Student_Tests>(
      column: DatabaseKeys.studentId,
      value: studentId,
    );
    return data.map((e) => Student_Tests.fromJson(e)).toList();
  }

  @override
  Future<List<Grades>> fetchGrades() async {
    final data = await connection.fetchAll<Grades>();
    return data.map((e) => Grades.fromJson(e)).toList();
  }

  @override
  Future<StudentWithStats> fetchStudentDashboard({
    required String studentId,
    required String lang,
  }) async {
    final data = await Supabase.instance.client.rpc(
      DatabaseFunctions.studentDashboardInfoFn,
      params: {DatabaseKeys.lang: lang, DatabaseKeys.studentUuid: studentId},
    );
    return StudentWithStats.fromJson(data);
  }

  @override
  Future<void> addScheduledExam({
    required Scheduled_Exams scheduledExam,
  }) async {
    await connection.add<Scheduled_Exams>(scheduledExam);
  }

  @override
  Future<Scheduled_Exams> fetchScheduledExam({
    required String studentId,
  }) async {
    final response = await connection.fetch<Scheduled_Exams>(
      column: DatabaseKeys.studentId,
      value: studentId,
    );
    return Scheduled_Exams.fromJson(response);
  }

  @override
  Future<void> updateScheduledExam({
    required Scheduled_Exams scheduledExam,
  }) async {
    await connection.update<Scheduled_Exams>(scheduledExam);
  }
}
