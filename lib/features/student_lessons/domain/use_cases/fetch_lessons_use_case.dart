import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_lessons/domain/repos/i_student_lesson_repo.dart';

class FetchLessonsUseCase {
  final IStudentLessonRepo repo;
  FetchLessonsUseCase(this.repo);
  Future<List<Books>> execute() async {
    return await repo.getAllUnits();
  }
}
