import 'package:flutter/material.dart';
import 'package:iknow/core/enums/message_type.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/audio_message_model/audio_message_model.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/image_message_model/image_message_model.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/message_model/message_model.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/text_message_model/text_message_model.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/messages/audio_message_widget.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/messages/image_message_widget.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/messages/text_message_widget.dart';

class MessageWidget extends StatelessWidget {
  const MessageWidget({super.key, required this.message});
  final IMessageModel message;
  @override
  Widget build(BuildContext context) {
    switch (message.type) {
      case MessageType.text:
        return TextMessageWidget(message: message as TextMessageModel);
      case MessageType.audio:
        return AudioMessageWidget(message: message as AudioMessageModel);
      case MessageType.image:
        return ImageMessageWidget(message: message as ImageMessageModel);
    }
  }
}
