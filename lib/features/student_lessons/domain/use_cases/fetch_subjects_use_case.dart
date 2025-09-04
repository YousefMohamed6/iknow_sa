import 'package:iknow/features/student_lessons/domain/repos/i_student_lesson_repo.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';

class FetchStudentSubjectsUseCase {
  final IStudentLessonRepo _repo;

  FetchStudentSubjectsUseCase(this._repo);
  Future<List<Subjects>> execute({required String gradeId}) async {
    return await _repo.fetchSubjects(gradeId: gradeId);
  }
}
