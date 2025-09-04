import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/student_data/data/model/grade_model/grade.dart';
import 'package:iknow/features/student_data/data/model/scheduled_exams/scheduled_exams.dart';
import 'package:iknow/features/student_data/data/model/student_dashboard/student_with_stats.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_data/data/model/student_with_classification_model/student_with_classification.dart';

abstract interface class IStudentDataRepo {
  Future<void> addStudent({required Students student});
  Future<void> removeStudent({required Students student});
  Future<void> updateStudent({required Students student});
  Future<List<StudentWithClassification>> getStudents({
    required String lang,
    required String parentId,
  });
  Future<Parents> getParentData({required String email});
  Future<StudentWithStats> fetchStudentDashboard({
    required String studentId,
    required String lang,
  });
  Future<List<Student_Tests>> fetchStudentTests({required String studentId});
  Future<List<Grades>> fetchGrades();
  Future<Scheduled_Exams> fetchScheduledExam({required String studentId});
  Future<void> addScheduledExam({required Scheduled_Exams scheduledExam});
  Future<void> updateScheduledExam({required Scheduled_Exams scheduledExam});
}
