import 'package:get_it/get_it.dart';
import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/data/remote_data_source/remote_connection.dart';
import 'package:iknow/core/extentions/getit_extension.dart';
import 'package:iknow/features/student_test/data/repos/student_test_repo_impl.dart';
import 'package:iknow/features/student_test/domain/repos/i_student_test_repo.dart';
import 'package:iknow/features/student_test/domain/use_cases/fetch_correction_use_case.dart';
import 'package:iknow/features/student_test/domain/use_cases/fetch_quetions_use_case.dart';
import 'package:iknow/features/student_test/domain/use_cases/start_question_use_case.dart';
import 'package:iknow/features/student_test/domain/use_cases/submit_anwser_use_case.dart';
import 'package:iknow/features/student_test/presentation/manager/student_test_cubit.dart';

class StudentTestDi {
  final sl = GetIt.instance;

  void initDi() {
    sl.registerSingletonSafely<IConnection>(RemoteConnection());
    sl.registerSingletonSafely<IStudentTestRepo>(
      StudentTestRepoImpl(connection: sl<IConnection>()),
    );
    sl.registerSingletonSafely<FetchQuetionsUseCase>(
      FetchQuetionsUseCase(sl<IStudentTestRepo>()),
    );
    sl.registerSingletonSafely<StartQuestionUseCase>(
      StartQuestionUseCase(sl<IStudentTestRepo>()),
    );
    sl.registerSingletonSafely<SubmitAnswerUseCase>(
      SubmitAnswerUseCase(sl<IStudentTestRepo>()),
    );
    sl.registerSingletonSafely<FetchCorrectionUseCase>(
      FetchCorrectionUseCase(sl<IStudentTestRepo>()),
    );
    sl.registerLazySingletonSafely(
      () => StudentTestCubit(
        sl<FetchQuetionsUseCase>(),
        sl<StartQuestionUseCase>(),
        sl<SubmitAnswerUseCase>(),
        sl<FetchCorrectionUseCase>(),
      ),
    );
  }
}
