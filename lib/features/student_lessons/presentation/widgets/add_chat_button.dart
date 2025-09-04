import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/features/student_lessons/presentation/views/select_subject_view.dart';
import 'package:iknow/generated/app_localizations.dart';

class AddChatButton extends StatelessWidget {
  const AddChatButton({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StudentLessonsCubit>();
    return Padding(
      padding: EdgeInsets.only(bottom: 48.h),
      child: FloatingActionButton(
        shape: const CircleBorder(),
        child: Icon(Icons.add),
        onPressed: () async {
          if (cubit.isActive == false) {
            ToastMessage.show(msg: AppLocalizations.of(context)!.unSubscribed);
          } else {
            await showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              useSafeArea: true,
              builder: (_) {
                return BlocProvider.value(
                  value: cubit,
                  child: SelectSubjectView(),
                );
              },
            );
          }
        },
      ),
    );
  }
}
