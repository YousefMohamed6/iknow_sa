import 'package:iknow/features/student_data/data/model/student_model/student.dart';
import 'package:iknow/features/student_data/domin/repos/i_student_data_repo.dart';

class UpdateStudentUseCase {
  final IStudentDataRepo _studentDataRepo;
  UpdateStudentUseCase(this._studentDataRepo);
  Future<void> execute({
    required Students student,
  }) async {
    await _studentDataRepo.updateStudent(student: student);
  }
}
