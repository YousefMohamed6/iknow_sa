import 'package:iknow/features/student_data/data/model/student_model/student.dart';
import 'package:iknow/features/student_data/domin/repos/i_student_data_repo.dart';

class DeleteStudentUseCase {
  final IStudentDataRepo _studentDataRepo;
  DeleteStudentUseCase(this._studentDataRepo);

  Future<void> execute({required Students student}) async {
    await _studentDataRepo.removeStudent(student: student);
  }
}
