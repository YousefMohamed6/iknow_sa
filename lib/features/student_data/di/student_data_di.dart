import 'package:get_it/get_it.dart';
import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/data/remote_data_source/remote_connection.dart';
import 'package:iknow/core/extentions/getit_extension.dart';
import 'package:iknow/core/services/firebase_storage_service.dart';
import 'package:iknow/core/services/image_picker_service.dart';
import 'package:iknow/features/student_data/data/repos/student_data_repo_impl.dart';
import 'package:iknow/features/student_data/domin/repos/i_student_data_repo.dart';
import 'package:iknow/features/student_data/domin/use_cases/add_student_use_case.dart';
import 'package:iknow/features/student_data/domin/use_cases/delete_student_use_case.dart';
import 'package:iknow/features/student_data/domin/use_cases/fetch_all_students.dart';
import 'package:iknow/features/student_data/domin/use_cases/fetch_grades.dart';
import 'package:iknow/features/student_data/domin/use_cases/fetch_scheduled_exams_use_case.dart';
import 'package:iknow/features/student_data/domin/use_cases/fetch_student_tests_use_case.dart';
import 'package:iknow/features/student_data/domin/use_cases/fetch_student_with_stats_use_case.dart';
import 'package:iknow/features/student_data/domin/use_cases/update_scheduled_exams_use_case.dart';
import 'package:iknow/features/student_data/domin/use_cases/update_student_use_case.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';

class StudentDataDi {
  final sl = GetIt.instance;
  void initDi() {
    sl.registerLazySingletonSafely<IConnection>(() => RemoteConnection());
    sl.registerLazySingletonSafely<IStudentDataRepo>(
      () => StudentDataRepoImpl(connection: sl<IConnection>()),
    );
    sl.registerLazySingletonSafely<ImagePickerService>(
      () => ImagePickerService(),
    );
    sl.registerLazySingletonSafely<FirebaseStorageService>(
      () => FirebaseStorageService(),
    );
    sl.registerLazySingletonSafely<FetchAllStudents>(
      () => FetchAllStudents(sl<IStudentDataRepo>()),
    );
    sl.registerLazySingletonSafely<AddStudentUseCase>(
      () => AddStudentUseCase(sl<IStudentDataRepo>()),
    );
    sl.registerLazySingletonSafely<UpdateStudentUseCase>(
      () => UpdateStudentUseCase(sl<IStudentDataRepo>()),
    );
    sl.registerLazySingletonSafely<DeleteStudentUseCase>(
      () => DeleteStudentUseCase(sl<IStudentDataRepo>()),
    );
    sl.registerLazySingletonSafely<FetchStudentTestsUseCase>(
      () => FetchStudentTestsUseCase(sl<IStudentDataRepo>()),
    );
    sl.registerLazySingletonSafely<FetchAllGradesUseCase>(
      () => FetchAllGradesUseCase(sl<IStudentDataRepo>()),
    );
    sl.registerLazySingletonSafely<FetchStudentWithStatsUseCase>(
      () => FetchStudentWithStatsUseCase(sl<IStudentDataRepo>()),
    );
    sl.registerLazySingletonSafely<FetchScheduledExamsUseCase>(
      () => FetchScheduledExamsUseCase(sl<IStudentDataRepo>()),
    );
    sl.registerLazySingletonSafely<UpdateScheduledExamsUseCase>(
      () => UpdateScheduledExamsUseCase(sl<IStudentDataRepo>()),
    );
    sl.registerLazySingletonSafely<StudentDataCubit>(
      () => StudentDataCubit(
        sl<ImagePickerService>(),
        sl<FirebaseStorageService>(),
        sl<FetchAllStudents>(),
        sl<AddStudentUseCase>(),
        sl<UpdateStudentUseCase>(),
        sl<DeleteStudentUseCase>(),
        sl<FetchStudentTestsUseCase>(),
        sl<FetchAllGradesUseCase>(),
        sl<FetchStudentWithStatsUseCase>(),
        sl<FetchScheduledExamsUseCase>(),
        sl<UpdateScheduledExamsUseCase>(),
      ),
    );
  }
}
