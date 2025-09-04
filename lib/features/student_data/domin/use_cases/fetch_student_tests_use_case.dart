import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_data/domin/repos/i_student_data_repo.dart';

class FetchStudentTestsUseCase {
  final IStudentDataRepo _repo;
  FetchStudentTestsUseCase(this._repo);
  Future<List<Student_Tests>> execute(String studentId) async {
    final data = await _repo.fetchStudentTests(studentId: studentId);
    data.removeWhere((e) => e.completedAt == null);
    data.sort(
      (Student_Tests a, Student_Tests b) =>
          a.completedAt!.compareTo(b.completedAt!),
    );
    return data;
  }
}
