import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/core/widgets/empty_widget.dart';
import 'package:iknow/features/student_lessons/data/model/chat_sessions/chat_session.dart';
import 'package:iknow/features/student_lessons/domain/entities/chat_model/chat_model.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/chat_item.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/date_line.dart';
import 'package:iknow/generated/app_localizations.dart';

class ChatSessionsView extends StatelessWidget {
  const ChatSessionsView({super.key});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocConsumer<StudentLessonsCubit, StudentLessonsState>(
      listener: (context, state) {
        if (state is UnSubscribed) {
          ToastMessage.show(msg: AppLocalizations.of(context)!.unSubscribed);
        }
      },
      buildWhen: (previous, current) =>
          current is Loading<List<Chat_Sessions>> ||
          current is Success<List<Chat_Sessions>> ||
          current is Empty<List<Chat_Sessions>> ||
          current is Error<List<Chat_Sessions>>,
      builder: (context, state) {
        if (state is Loading<List<Chat_Sessions>>) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is Empty<List<Chat_Sessions>>) {
          return EmptyWidget(
            imagePath: AppImages.lessonsIcon,
            height: size.height * 0.15,
            width: size.width * 0.35,
            title: AppLocalizations.of(context)!.emptyLessons,
            message: AppLocalizations.of(context)!.emptyLessonsMessage,
          );
        }
        if (state is Success<List<Chat_Sessions>>) {
          return AllChatSessions(chats: state.data);
        }
        return Container();
      },
    );
  }
}

class AllChatSessions extends StatelessWidget {
  const AllChatSessions({super.key, required this.chats});

  final List<Chat_Sessions> chats;

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final size = MediaQuery.of(context).size;
    final cubit = context.watch<StudentLessonsCubit>();
    return SafeArea(
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final element = chats[index];
          final unit = cubit.units.firstWhere(
            (unit) => unit.id == element.bookId,
          );
          final unitName = isArabic ? unit.arabicTitle : unit.englishTitle;
          final chatName = cubit.units.isEmpty ? '' : unitName;
          final lastMessage = element.fullChat.isEmpty
              ? ''
              : element.fullChat.last.content;
          final chatModel = ChatEntity(
            name: chatName,
            lastMessage: lastMessage,
            lastMessageTime: element.updatedAt,
            fullChat: element.fullChat,
          );
          final previousChat = index == 0 ? null : chats[index - 1];
          bool isNewDay = false;
          if (previousChat == null) {
            isNewDay = true;
          } else {
            final currentDate = DateTime(
              element.updatedAt.year,
              element.updatedAt.month,
              element.updatedAt.day,
            );
            final previousDate = DateTime(
              previousChat.updatedAt.year,
              previousChat.updatedAt.month,
              previousChat.updatedAt.day,
            );
            isNewDay = currentDate != previousDate;
          }
          final widgets = <Widget>[];
          if (isNewDay) {
            final chatDate = DateTime(
              element.updatedAt.year,
              element.updatedAt.month,
              element.updatedAt.day,
            );
            final now = DateTime.now();
            final today = DateTime(now.year, now.month, now.day);
            final yesterday = today.subtract(Duration(days: 1));
            if (chatDate == today) {
              widgets.add(DateLine(chat: chatModel, isToday: true));
            } else if (chatDate == yesterday) {
              widgets.add(DateLine(chat: chatModel, isYesterday: true));
            } else {
              widgets.add(DateLine(chat: chatModel));
            }
          }
          widgets.add(
            ChatItem(
              title: chatName,
              subTitle: lastMessage,
              chat: chats[index],
            ),
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: widgets,
          );
        },
      ),
    );
  }
}
