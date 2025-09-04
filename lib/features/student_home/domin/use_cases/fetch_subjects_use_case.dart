import 'package:iknow/features/student_home/domin/repos/i_student_home.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';

class FetchSubjectsUseCase {
  final IStudentHomeRepo _studentRepo;
  FetchSubjectsUseCase(this._studentRepo);
  Future<List<Subjects>> execute({required String gradeId}) async {
    return await _studentRepo.fetchSubjects(gradeId: gradeId);
  }
}
