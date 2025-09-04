import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/core/widgets/custom_text_field_with_lable.dart';
import 'package:iknow/features/student_lessons/data/model/ai_answer_model/ai_answer_model.dart';
import 'package:iknow/features/student_lessons/data/model/chat_session_model/chat_session_model.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/features/student_lessons/presentation/views/student_lessons_view.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/units/units_list_view.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/units/units_table_image.dart';
import 'package:iknow/generated/app_localizations.dart';

class AddChatForm extends StatelessWidget {
  const AddChatForm({
    super.key,
    required this.units,
  });
  final List<Books> units;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StudentLessonsCubit>();
    return BlocListener<StudentLessonsCubit, StudentLessonsState>(
      listener: (context, state) {
        if (state is Error<ChatSessionModel>) {
          ToastMessage.show(
            msg: AppLocalizations.of(context)!.pageNotFound,
          );
        }
        if (state is Success<AssistantAnswer>) {
          // use replacement to avoid old stack and fetch new chats
          context.pushReplacementNamed(
            StudentLessonsView.routeName,
            extra: state.data.sessionId,
          );
        }
      },
      child: SafeArea(
        child: Form(
          key: cubit.formKey,
          child: ListView(
            padding: const EdgeInsets.all(8.0),
            children: [
              UnitsTableImage(),
              SizedBox(height: 16.h),
              CustomTextFieldWithLable(
                controller: cubit.messageTextController,
                lableText: AppLocalizations.of(context)!.writeYourMessage,
                hintText: AppLocalizations.of(context)!.writeYourMessage,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return AppLocalizations.of(context)!.writeYourMessage;
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.h),
              CustomTextFieldWithLable(
                controller: cubit.pageNumberController,
                lableText: AppLocalizations.of(context)!.enterPageNumber,
                hintText: AppLocalizations.of(context)!.enterPageNumber,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (int.tryParse(value ?? '') == null && value?.isNotEmpty == true) {
                    return AppLocalizations.of(context)!.invalidPageNumber;
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.h),
              UnitsListView(
                units: units,
                onTap: (unit) async => await cubit.startNewChat(unit: unit),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
