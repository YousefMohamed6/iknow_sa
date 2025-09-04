import 'dart:io';

import 'package:avatar_glow/avatar_glow.dart';
import 'package:chat_bubbles/chat_bubbles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/custom_text_field.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/text_message_model/text_message_model.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/generated/app_localizations.dart';

class TextMessageWidget extends StatelessWidget {
  const TextMessageWidget({super.key, required this.message});
  final TextMessageModel message;
  @override
  Widget build(BuildContext context) {
    bool isSender = message.fromUser;
    return Column(
      crossAxisAlignment: isSender
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
      children: [
        Directionality(
          textDirection: TextDirection.ltr,
          child: BubbleNormal(
            text: message.message,
            color: isSender
                ? Theme.of(context).primaryColor
                : Theme.of(context).primaryColor.withOpacity(0.25),
            tail: true,
            textStyle: TextStyle(
              color: isSender ? Colors.white : Colors.black54,
              fontSize: 12.sp,
            ),
            isSender: isSender,
          ),
        ),
        isSender
            ? const SizedBox.shrink()
            : Padding(
                padding: EdgeInsetsDirectional.only(
                  start: isSender ? 16.w : 0,
                  end: isSender ? 0 : 16.w,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.thumb_down_alt_outlined, size: 20.w),
                      onPressed: () async {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const SizedBox(height: 16),
                                Text(
                                  AppLocalizations.of(context)!.feedbackPrompt,
                                ),
                                const SizedBox(height: 16),
                                CustomTextField(
                                  controller: context
                                      .read<StudentLessonsCubit>()
                                      .feedbackText,
                                  hintText: AppLocalizations.of(
                                    context,
                                  )!.feedbackHint,
                                ),
                                const SizedBox(height: 16),
                                CustomButton(
                                  onPressed: () async {
                                    await context
                                        .read<StudentLessonsCubit>()
                                        .sendFeedback1(message.message);
                                    context.pop();
                                  },
                                  text: AppLocalizations.of(context)!.submit,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      color: Theme.of(context).primaryColor,
                    ),
                    BlocBuilder<StudentLessonsCubit, StudentLessonsState>(
                      builder: (context, state) {
                        return GestureDetector(
                          onTap: () async {
                            await context
                                .read<StudentLessonsCubit>()
                                .textToSpeech(message.message);
                          },
                          child: AvatarGlow(
                            animate: state is Loading<File>,
                            child: Icon(
                              state is Loading<File>
                                  ? Icons.volume_up
                                  : Icons.volume_down,
                              color: Theme.of(context).primaryColor,
                              size: 24.w,
                            ),
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.copy, size: 20.w),
                      onPressed: () async {
                        await Clipboard.setData(
                          ClipboardData(text: message.message),
                        );
                        ToastMessage.show(
                          msg: AppLocalizations.of(context)!.copied,
                        );
                      },
                      color: Theme.of(context).primaryColor,
                    ),
                  ],
                ),
              ),
      ],
    );
  }
}
