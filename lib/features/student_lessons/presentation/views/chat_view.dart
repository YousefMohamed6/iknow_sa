import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iknow/core/enums/chat_role.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/features/auth/presentation/widgets/custom_select_button.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/text_message_model/text_message_model.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/add_chat_button.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/chat_messages.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/pdf_viewer.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:uuid/uuid.dart';

class ChatView extends StatelessWidget {
  const ChatView({super.key});
  static const routeName = '/student/chat';

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final bool isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    final cubit = context.watch<StudentLessonsCubit>();
    final ValueNotifier<bool> isBook = ValueNotifier(false);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          isArabic ? cubit.unit.arabicTitle : cubit.unit.englishTitle,
          style: theme.textTheme.titleMedium,
        ),
        actions: [CustomBackButton()],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: AddChatButton(),
      body: BlocListener<StudentLessonsCubit, StudentLessonsState>(
        listener: (context, state) {
          if (state is UnSubscribed) {
            ToastMessage.show(msg: appLocalizations.unSubscribed);
          }
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          child: SafeArea(
            child: Column(
              children: [
                CustomSelectButtons(
                  isFirstSelected: isBook,
                  fristButtonText: appLocalizations.book,
                  secondButtonText: appLocalizations.allMessages,
                ),
                Expanded(
                  child: ValueListenableBuilder(
                    valueListenable: isBook,
                    builder: (context, value, child) {
                      return IndexedStack(
                        index: value ? 0 : 1,
                        children: [
                          PdfViewer(pdfUrl: cubit.unit.pdfUrl),
                          ChatMessages(
                            scrollController: cubit.scrollController,
                            messages: cubit.selectedChat!.fullChat
                                .map(
                                  (e) => TextMessageModel(
                                    id: Uuid().v4(),
                                    message: e.content,
                                    createdAt: DateTime.now(),
                                    fromUser: e.role == ChatRole.student,
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
