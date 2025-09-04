import 'package:iknow/features/student_data/data/model/scheduled_exams/scheduled_exams.dart';
import 'package:iknow/features/student_data/domin/repos/i_student_data_repo.dart';

class UpdateScheduledExamsUseCase {
  final IStudentDataRepo studentDataRepo;

  UpdateScheduledExamsUseCase(this.studentDataRepo);

  Future<void> execute({required Scheduled_Exams scheduledExam}) async {
    await studentDataRepo.updateScheduledExam(scheduledExam: scheduledExam);
  }
}
