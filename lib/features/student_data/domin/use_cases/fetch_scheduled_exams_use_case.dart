import 'package:iknow/features/student_data/data/model/scheduled_exams/scheduled_exams.dart';
import 'package:iknow/features/student_data/domin/repos/i_student_data_repo.dart';

class FetchScheduledExamsUseCase {
  final IStudentDataRepo studentDataRepo;

  FetchScheduledExamsUseCase(this.studentDataRepo);

  Future<Scheduled_Exams> execute({required String studentId}) async {
    return await studentDataRepo.fetchScheduledExam(studentId: studentId);
  }
}