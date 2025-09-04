import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/core/widgets/empty_widget.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/features/student_lessons/presentation/views/add_chat_form.dart';
import 'package:iknow/generated/app_localizations.dart';

class AddChatView extends StatelessWidget {
  const AddChatView({super.key});
  static const routeName = '/student/addChat';
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StudentLessonsCubit>();
    final subjectId =
        GoRouter.of(context).state.uri.queryParameters[AppKeys.kSubjectId];
    final units =
        cubit.units.where((unit) => unit.subjectId == subjectId).toList();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          CustomBackButton(),
        ],
      ),
      body: IndexedStack(
        index: cubit.units.isEmpty ? 0 : 1,
        children: [
          EmptyWidget(
            imagePath: AppImages.subjectsIcon,
            title: AppLocalizations.of(context)!.emptyUnits,
            message: AppLocalizations.of(context)!.emptyUnitsMessage,
          ),
          AddChatForm(units: units),
        ],
      ),
    );
  }
}
