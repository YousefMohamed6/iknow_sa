import 'package:iknow/core/data/remote_data_source/database_keys.dart';
import 'package:iknow/features/student_lessons/data/model/ai_answer_model/ai_answer_model.dart';
import 'package:iknow/features/student_lessons/data/model/student_questiom_model/student_question_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ChatWithAiUseCase {
  Future<AssistantAnswer> execute({required StudentQuestion message}) async {
    final response = await Supabase.instance.client.functions.invoke(
      DatabaseKeys.chatWithPage,
      body: message.toJson(),
    );
    return AssistantAnswer.fromJson(response.data);
  }
}
