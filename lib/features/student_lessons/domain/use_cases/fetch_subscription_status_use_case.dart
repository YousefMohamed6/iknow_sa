import 'package:iknow/features/student_lessons/domain/repos/i_student_lesson_repo.dart';

class FetchSubscriptionStatusUseCase {
  final IStudentLessonRepo studentLessonRepo;

  FetchSubscriptionStatusUseCase(this.studentLessonRepo);

  Future<bool> execute(String parentFirebaseUid) async {
    final parent = await studentLessonRepo.fetchParentData(parentFirebaseUid);
    final subscpion = await studentLessonRepo.fetchParentSubscription(
      parent.id,
    );
    return subscpion.isActive;
  }
}
