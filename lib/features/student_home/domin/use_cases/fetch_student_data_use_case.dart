import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';
import 'package:iknow/features/student_home/domin/repos/i_student_home.dart';

class FetchStudentDataUseCase {
  final IStudentHomeRepo _studentRepo;

  FetchStudentDataUseCase(this._studentRepo);
  Future<Students> execute() async {
    final studentId = await SecureStorageService.instance
            .readSecureData(AppKeys.kStudentId) ??
        '';
    return _studentRepo.fetchStudentData(id: studentId);
  }
}
