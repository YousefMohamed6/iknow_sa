import 'package:get_it/get_it.dart';
import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/data/remote_data_source/remote_connection.dart';
import 'package:iknow/core/extentions/getit_extension.dart';
import 'package:iknow/features/student_test/data/repos/student_test_repo_impl.dart';
import 'package:iknow/features/student_test/domain/repos/i_student_test_repo.dart';
import 'package:iknow/features/student_test/domain/use_cases/fetch_student_answers.dart';
import 'package:iknow/features/student_test/domain/use_cases/fetch_student_questions.dart';
import 'package:iknow/features/student_test/presentation/manager/correction/correction_cubit.dart';

class CorrectionDi {
  final sl = GetIt.instance;
  void initDi() {
    sl.registerSingletonSafely<IConnection>(RemoteConnection());
    sl.registerSingletonSafely<IStudentTestRepo>(
      StudentTestRepoImpl(connection: sl<IConnection>()),
    );
    sl.registerSingletonSafely<FetchStudentQuestionsUseCase>(
      FetchStudentQuestionsUseCase(sl<IStudentTestRepo>()),
    );
    sl.registerSingletonSafely<FetchStudentAnswersUseCase>(
      FetchStudentAnswersUseCase(sl<IStudentTestRepo>()),
    );
    sl.registerFactorySafely<CorrectionCubit>(
      () => CorrectionCubit(
        sl<FetchStudentAnswersUseCase>(),
        sl<FetchStudentQuestionsUseCase>(),
      ),
    );
  }
}
