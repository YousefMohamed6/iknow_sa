import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/features/student_home/presentation/views/choose_subject_view.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/generated/app_localizations.dart';

class AddTestButton extends StatelessWidget {
  const AddTestButton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: 48.h),
      child: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: theme.colorScheme.primary,
        child: Icon(Icons.add),
        onPressed: () async {
          final cubit = context.read<StudentLessonsCubit>();
          if (cubit.isActive == false) {
            ToastMessage.show(msg: AppLocalizations.of(context)!.unSubscribed);
          } else {
            final subjects = cubit.subjects;
            context.pushNamed(
              ChooseSubjectView.routeName,
              extra: subjects,
              queryParameters: {AppKeys.kIsTest: false.toString()},
            );
          }
        },
      ),
    );
  }
}
