import 'package:get_it/get_it.dart';
import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/data/remote_data_source/remote_connection.dart';
import 'package:iknow/core/extentions/getit_extension.dart';
import 'package:iknow/features/student_home/data/repos/student_home_repo_impl.dart';
import 'package:iknow/features/student_home/domin/repos/i_student_home.dart';
import 'package:iknow/features/student_home/domin/use_cases/fetch_student_data_use_case.dart';
import 'package:iknow/features/student_home/domin/use_cases/fetch_subjects_use_case.dart';
import 'package:iknow/features/student_home/domin/use_cases/fetch_units_use_case.dart';
import 'package:iknow/features/student_home/presentation/manager/student_home_cubit.dart';
import 'package:iknow/features/student_home/domin/use_cases/fetch_subscription_status_use_case.dart';

class StudentHomeDi {
  final sl = GetIt.instance;

  void initDi() {
    sl.registerLazySingletonSafely<IConnection>(() => RemoteConnection());
    sl.registerLazySingletonSafely<IStudentHomeRepo>(
      () => StudentHomeRepoImpl(connection: sl<IConnection>()),
    );

    sl.registerLazySingletonSafely<FetchStudentDataUseCase>(
      () => FetchStudentDataUseCase(sl<IStudentHomeRepo>()),
    );
    sl.registerLazySingletonSafely<FetchSubjectsUseCase>(
      () => FetchSubjectsUseCase(sl<IStudentHomeRepo>()),
    );
    sl.registerLazySingletonSafely<FetchUnitsUseCase>(
      () => FetchUnitsUseCase(sl<IStudentHomeRepo>()),
    );
    sl.registerLazySingletonSafely<ValidateSubscriptionStatusUseCase>(
      () => ValidateSubscriptionStatusUseCase(sl<IStudentHomeRepo>()),
    );
    sl.registerLazySingletonSafely<StudentHomeCubit>(
      () => StudentHomeCubit(
        fetchStudentDataUseCase: sl(),
        fetchSubjectsUseCase: sl(),
        fetchUnitsUseCase: sl(),
        validateSubscriptionStatus: sl(),
      ),
    );
  }
}
