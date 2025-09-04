import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/message_model/message_model.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/text_message_model/text_message_model.dart';
import 'package:iknow/features/student_lessons/data/model/student_questiom_model/student_question_model.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/chat_text_field.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/messages/message_widget.dart';
import 'package:uuid/uuid.dart';

class ChatMessages extends StatefulWidget {
  const ChatMessages(
      {super.key, required this.messages, required this.scrollController});
  final List<IMessageModel> messages;
  final ScrollController scrollController;

  @override
  State<ChatMessages> createState() => _ChatMessagesState();
}

class _ChatMessagesState extends State<ChatMessages> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) async {
        await Future.delayed(const Duration(seconds: 1));
        await widget.scrollController.animateTo(
          widget.scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOut,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<StudentLessonsCubit, StudentLessonsState>(
      buildWhen: (previous, current) =>
          current is Loading<StudentQuestion> ||
          current is Success<StudentQuestion>,
      builder: (context, state) {
        if (state is Loading<StudentQuestion>) {
          widget.messages.add(
            TextMessageModel(
              id: Uuid().v4(),
              message: '....',
              createdAt: DateTime.now().add(Duration(seconds: 1)),
              fromUser: false,
            ),
          );
        }
        return Column(
          children: [
            Expanded(
              child: ListView.separated(
                controller: widget.scrollController,
                itemCount: widget.messages.length,
                separatorBuilder: (context, index) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  return MessageWidget(
                    message: widget.messages[index],
                  );
                },
              ),
            ),
            ChatTextField(),
          ],
        );
      },
      listener: (context, state) {
        if (state is Success<StudentQuestion>) {
          context.read<StudentLessonsCubit>().navigateToLastMessage();
        }
      },
    );
  }
}
