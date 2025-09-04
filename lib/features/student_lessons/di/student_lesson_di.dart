import 'package:get_it/get_it.dart';
import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/data/remote_data_source/remote_connection.dart';
import 'package:iknow/core/extentions/getit_extension.dart';
import 'package:iknow/features/student_lessons/data/repos/student_lesson_repo_impl.dart';
import 'package:iknow/features/student_lessons/domain/repos/i_student_lesson_repo.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/chat_with_ai_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/fetch_all_chats_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/fetch_lessons_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/fetch_student_data_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/fetch_student_tests_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/fetch_subjects_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/fetch_subscription_status_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/send_feedback_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/start_new_chat_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/text_to_speech_use_case.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';

class StudentLessonDi {
  final sl = GetIt.instance;

  void initDi() {
    sl.registerSingletonSafely<IConnection>(RemoteConnection());
    sl.registerSingletonSafely<IStudentLessonRepo>(
      StudentLessonRepoImpl(connection: sl<IConnection>()),
    );
    sl.registerSingletonSafely<FetchLessonsUseCase>(
      FetchLessonsUseCase(sl<IStudentLessonRepo>()),
    );
    sl.registerSingletonSafely<FetchAllChatsUseCase>(
      FetchAllChatsUseCase(sl<IStudentLessonRepo>()),
    );
    sl.registerSingletonSafely<ChatWithAiUseCase>(ChatWithAiUseCase());
    sl.registerSingletonSafely<StartNewChatUseCase>(
      StartNewChatUseCase(sl<IStudentLessonRepo>()),
    );
    sl.registerSingletonSafely<FetchAllStudentTestsUseCase>(
      FetchAllStudentTestsUseCase(sl<IStudentLessonRepo>()),
    );
    sl.registerSingletonSafely<FetchStudentAccountUseCase>(
      FetchStudentAccountUseCase(sl<IStudentLessonRepo>()),
    );
    sl.registerSingletonSafely<FetchStudentSubjectsUseCase>(
      FetchStudentSubjectsUseCase(sl<IStudentLessonRepo>()),
    );
    sl.registerSingletonSafely<FetchSubscriptionStatusUseCase>(
      FetchSubscriptionStatusUseCase(sl<IStudentLessonRepo>()),
    );
    sl.registerSingletonSafely<TextToSpeechUseCase>(
      TextToSpeechUseCase(sl<IStudentLessonRepo>()),
    );
    sl.registerSingletonSafely<SendFeedbackUseCase>(
      SendFeedbackUseCase(sl<IStudentLessonRepo>()),
    );
    sl.registerLazySingletonSafely(
      () => StudentLessonsCubit(
        sl<FetchStudentAccountUseCase>(),
        sl<FetchLessonsUseCase>(),
        sl<FetchAllChatsUseCase>(),
        sl<ChatWithAiUseCase>(),
        sl<StartNewChatUseCase>(),
        sl<FetchAllStudentTestsUseCase>(),
        sl<FetchStudentSubjectsUseCase>(),
        sl<FetchSubscriptionStatusUseCase>(),
        sl<TextToSpeechUseCase>(),
        sl<SendFeedbackUseCase>(),
      ),
    );
  }
}
