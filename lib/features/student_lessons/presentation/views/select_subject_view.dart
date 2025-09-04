import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/empty_widget.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/features/student_lessons/presentation/views/add_chat_view.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/all_subject_list.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';
import 'package:iknow/generated/app_localizations.dart';

class SelectSubjectView extends StatelessWidget {
  const SelectSubjectView({super.key});
  @override
  Widget build(BuildContext context) {
    final ValueNotifier<Subjects?> selectedSubject = ValueNotifier(null);
    final cubit = context.read<StudentLessonsCubit>();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [CustomBackButton()],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: cubit.subjects.isEmpty ? 0 : 1,
          children: [
            EmptyWidget(
              imagePath: AppImages.subjectsIcon,
              title: AppLocalizations.of(context)!.emptyMaterial,
              message: AppLocalizations.of(context)!.emptyMaterialMessage,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Expanded(
                    child: AllSubjectsList(
                      selectedSubject: selectedSubject,
                    ),
                  ),
                  CustomButton(
                    text: AppLocalizations.of(context)!.next,
                    onPressed: () async {
                      if (selectedSubject.value == null) {
                        ToastMessage.show(
                          msg: AppLocalizations.of(context)!.selectMaterial,
                        );
                      } else {
                        context.pop();
                        context.pushNamed(
                          AddChatView.routeName,
                          queryParameters: {
                            AppKeys.kSubjectId: selectedSubject.value?.id,
                          },
                        );
                      }
                    },
                  ),
                  SizedBox(height: 16.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
