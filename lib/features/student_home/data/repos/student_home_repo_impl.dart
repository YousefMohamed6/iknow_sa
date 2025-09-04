import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/data/remote_data_source/database_functions.dart';
import 'package:iknow/core/data/remote_data_source/database_keys.dart';
import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';
import 'package:iknow/features/student_home/domin/repos/i_student_home.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StudentHomeRepoImpl implements IStudentHomeRepo {
  final IConnection connection;

  StudentHomeRepoImpl({required this.connection});
  @override
  Future<Students> fetchStudentData({required String id}) async {
    final data = await connection.fetch<Students>(
      column: DatabaseKeys.uniqueId,
      value: id,
    );
    return Students.fromJson(data);
  }

  @override
  Future<List<Subjects>> fetchSubjects({required String gradeId}) async {
    final data = await connection.fetchList<Subjects>(
      column: DatabaseKeys.gradeId,
      value: gradeId,
    );
    return data.map((e) => Subjects.fromJson(e)).toList();
  }

  @override
  Future<List<Books>> fetchUnits({required String subjectId}) async {
    final data = await connection.fetchList<Books>(
      column: DatabaseKeys.subjectId,
      value: subjectId,
    );
    return data.map((e) => Books.fromJson(e)).toList();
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
}
