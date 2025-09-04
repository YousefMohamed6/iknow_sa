import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/features/student_lessons/data/model/chat_sessions/chat_session.dart';
import 'package:iknow/features/student_lessons/domain/repos/i_student_lesson_repo.dart';

class FetchAllChatsUseCase {
  final IStudentLessonRepo _studentLessonRepo;
  FetchAllChatsUseCase(this._studentLessonRepo);
  Future<List<Chat_Sessions>> execute() async {
    final studentId = await SecureStorageService.instance.readSecureData(
          AppKeys.kStudentId,
        ) ??
        '';
    final chats = await _studentLessonRepo.fetchAllChat(
      studentId: studentId,
    );
    chats.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return chats;
  }
}
