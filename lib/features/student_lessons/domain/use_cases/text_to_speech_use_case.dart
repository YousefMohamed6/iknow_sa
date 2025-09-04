import 'dart:typed_data';

import 'package:iknow/features/student_lessons/domain/repos/i_student_lesson_repo.dart';

class TextToSpeechUseCase {
  final IStudentLessonRepo _studentLessonRepo;
  TextToSpeechUseCase(this._studentLessonRepo);
  Future<Uint8List> execute({required String text}) async =>
      await _studentLessonRepo.textToSpeech(text: text);
}
