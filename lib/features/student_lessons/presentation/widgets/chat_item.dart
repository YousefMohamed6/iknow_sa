import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/features/student_lessons/data/model/chat_sessions/chat_session.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/features/student_lessons/presentation/views/chat_view.dart';

class ChatItem extends StatelessWidget {
  const ChatItem({
    super.key,
    required this.title,
    required this.subTitle,
    required this.chat,
  });
  final String title;
  final String subTitle;
  final Chat_Sessions chat;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        final cubit = context.read<StudentLessonsCubit>();
        cubit.selectChat(chat);
        context.pushNamed(
          ChatView.routeName,
        );
      },
      leading: Image.asset(AppImages.materialIcon),
      isThreeLine: true,
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      subtitle: Text(
        subTitle,
        maxLines: 3,
        overflow: TextOverflow.clip,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Colors.black26,
            ),
      ),
    );
  }
}
