import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:speech_to_text/speech_to_text.dart';

class ChatTextField extends StatefulWidget {
  const ChatTextField({super.key});

  @override
  State<ChatTextField> createState() => _ChatTextFieldState();
}

class _ChatTextFieldState extends State<ChatTextField> {
  ValueNotifier<bool> isListening = ValueNotifier(false);
  final SpeechToText speech = SpeechToText();
  String lastWords = '';
  @override
  void dispose() {
    super.dispose();
    speech.cancel();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final cubit = context.read<StudentLessonsCubit>();
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: TextField(
        maxLengthEnforcement: MaxLengthEnforcement.truncateAfterCompositionEnds,
        controller: cubit.messageTextController,
        onChanged: (val) async {
          await speech.cancel();
          isListening.value = false;
        },
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16.r)),
          hintText: appLocalizations.writeYourMessage,
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ValueListenableBuilder(
                valueListenable: isListening,
                builder: (context, value, child) {
                  return AvatarGlow(
                    animate: value,
                    glowColor: !value
                        ? Colors.white
                        : theme.colorScheme.primary,
                    duration: const Duration(milliseconds: 2000),
                    child: IconButton(
                      onPressed: () async {
                        await listen();
                      },
                      icon: Icon(
                        value ? Icons.mic : Icons.mic_none,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  );
                },
              ),
              IconButton(
                onPressed: () {
                  cubit.chatWithAi();
                },
                icon: Icon(Icons.send, color: theme.colorScheme.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> listen() async {
    final cubit = context.read<StudentLessonsCubit>();
    lastWords = cubit.messageTextController.text;
    if (isListening.value) {
      await speech.stop();
      isListening.value = false;
      return;
    }
    if (!isListening.value) {
      bool available = await speech.initialize(
        finalTimeout: Duration(seconds: 10),
        onStatus: (val) {
          if (val == 'notListening') {
            isListening.value = false;
          }
        },
        onError: (val) {
          isListening.value = false;
          return;
        },
      );
      if (available) {
        isListening.value = true;
        await speech.listen(
          cancelOnError: true,
          localeId: Localizations.localeOf(context).languageCode,
          listenMode: ListenMode.confirmation,
          onResult: (val) {
            List<String> recognizedWords = val.recognizedWords.split(' ');
            List<String> messageText = cubit.messageTextController.text.split(
              ' ',
            );
            if (recognizedWords.last == messageText.last) return;
            cubit.messageTextController.text =
                '${cubit.messageTextController.text} ${recognizedWords.last}';
          },
        );
      }
    }
  }

  String getTextDifference(String oldText, String newText) {
    if (newText.startsWith(oldText)) {
      return newText.substring(oldText.length).trim();
    }
    int minLength = oldText.length < newText.length
        ? oldText.length
        : newText.length;
    int diffIndex = 0;

    while (diffIndex < minLength && oldText[diffIndex] == newText[diffIndex]) {
      diffIndex++;
    }

    return newText.substring(diffIndex).trim();
  }
}
