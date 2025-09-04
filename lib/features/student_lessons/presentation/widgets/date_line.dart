import 'package:flutter/material.dart';
import 'package:iknow/core/utils/constants/app_values.dart';
import 'package:iknow/features/student_lessons/domain/entities/chat_model/chat_model.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:intl/intl.dart';

class DateLine extends StatelessWidget {
  const DateLine({
    super.key,
    required this.chat,
    this.isToday = false,
    this.isYesterday = false,
  });
  final bool isToday;
  final bool isYesterday;
  final ChatEntity chat;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 1,
          width: size.width * 0.30,
          color: Colors.black12,
        ),
        Text(
          isYesterday
              ? AppLocalizations.of(context)!.yesterday
              : isToday
                  ? AppLocalizations.of(context)!.today
                  : DateFormat(AppValues.dateFormat)
                      .format(chat.lastMessageTime),
          style: Theme.of(context).textTheme.titleSmall,
        ),
        Container(
          height: 1,
          width: size.width * 0.30,
          color: Colors.black12,
        ),
      ],
    );
  }
}
