import 'package:iknow/features/student_lessons/data/model/message_evaluations/message_evaluations.dart';
import 'package:iknow/features/student_lessons/domain/repos/i_student_lesson_repo.dart';

class SendFeedbackUseCase {
  final IStudentLessonRepo _studentLessonRepo;

  SendFeedbackUseCase(this._studentLessonRepo);

  Future<void> execute(Message_Evaluations messageEvaluations) async {
    await _studentLessonRepo.sendFeedback(
      messageEvaluations: messageEvaluations,
    );
  }
}
