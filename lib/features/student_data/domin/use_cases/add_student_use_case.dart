import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/features/student_data/data/model/scheduled_exams/scheduled_exams.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';
import 'package:iknow/features/student_data/domin/repos/i_student_data_repo.dart';
import 'package:ntp/ntp.dart';
import 'package:uuid/uuid.dart';

class AddStudentUseCase {
  final IStudentDataRepo _studentDataRepo;
  AddStudentUseCase(this._studentDataRepo);
  Future<void> execute({required Students student}) async {
    await _studentDataRepo.addStudent(student: student);
    final now = await NTP.now();
    final parentId =
        await SecureStorageService.instance.readSecureData(AppKeys.kParentId) ??
        '';
    final scheduledExam = Scheduled_Exams(
      id: Uuid().v4(),
      studentId: student.id,
      parentId: parentId,
      examDate: null,
      createdAt: now,
      updatedAt: now,
    );
    await _studentDataRepo.addScheduledExam(scheduledExam: scheduledExam);
  }

  // DateTime _getFirstDayOfNextMonth(DateTime now) {
  //   final nextMonth = (now.month < 12) ? now.month + 1 : 1;
  //   final nextYear = (now.month < 12) ? now.year : now.year + 1;
  //   return DateTime(nextYear, nextMonth, 1);
  // }
}
