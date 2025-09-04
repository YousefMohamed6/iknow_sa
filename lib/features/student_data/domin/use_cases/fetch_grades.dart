import 'package:iknow/features/student_data/data/model/grade_model/grade.dart';
import 'package:iknow/features/student_data/domin/repos/i_student_data_repo.dart';

class FetchAllGradesUseCase {
  final IStudentDataRepo studentDataRepo;
  FetchAllGradesUseCase(this.studentDataRepo);
  Future<List<Grades>> execute() async {
    final grades = await studentDataRepo.fetchGrades();
    grades.sort((a, b) => a.index.compareTo(b.index));
    return grades;
  }
}
