import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';

abstract interface class IStudentHomeRepo {
  Future<Students> fetchStudentData({required String id});

  Future<List<Subjects>> fetchSubjects({required String gradeId});
  Future<List<Books>> fetchUnits({required String subjectId});
  Future<Parents> fetchParentData(String parentFirebaseUid);
  Future<Subscriptions> fetchParentSubscription(String parentId);
}
