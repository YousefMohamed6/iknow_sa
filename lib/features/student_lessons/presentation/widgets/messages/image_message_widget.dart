import 'dart:convert';

import 'package:chat_bubbles/chat_bubbles.dart';
import 'package:flutter/material.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/image_message_model/image_message_model.dart';

class ImageMessageWidget extends StatelessWidget {
  const ImageMessageWidget({
    super.key,
    required this.message,
  });
  final ImageMessageModel message;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: BubbleNormalImage(
        id: message.id.toString(),
        image: RepaintBoundary(
          child: Image.memory(
            Base64Decoder().convert(message.imageBase64),
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
          ),
        ),
        color: message.fromUser
            ? Theme.of(context).primaryColor
            : Theme.of(context).primaryColor.withOpacity(0.25),
        isSender: message.fromUser,
      ),
    );
  }
}
