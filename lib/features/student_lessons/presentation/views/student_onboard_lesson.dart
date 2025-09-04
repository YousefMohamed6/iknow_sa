import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/features/onBoard/presentation/widgets/onboard_item.dart';
import 'package:iknow/features/student_lessons/data/model/ai_answer_model/ai_answer_model.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/features/student_lessons/presentation/views/student_lessons_view.dart';
import 'package:iknow/generated/app_localizations.dart';

class StudentOnBoardingLesson extends StatelessWidget {
  const StudentOnBoardingLesson({super.key});
  static const routeName = '/student/onboardLessons';

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final appLocalizations = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          child: Column(
            children: [
              Expanded(
                child: OnBoardItem(
                  imagePath: AppImages.studentOnBoardLesson,
                  title: appLocalizations.studentOnboardingLessonTitle,
                  subTitle: appLocalizations.studentOnboardingLessonSubtitle,
                ),
              ),
              BlocConsumer<StudentLessonsCubit, StudentLessonsState>(
                buildWhen: (previous, current) =>
                    current is Loading<AssistantAnswer> ||
                    current is Success<AssistantAnswer> ||
                    current is Error<AssistantAnswer> ||
                    current is UnSubscribed,
                listener: (context, state) {
                  if (state is Success<AssistantAnswer>) {
                    context.goNamed(
                      StudentLessonsView.routeName,
                      extra: state.data.sessionId,
                    );
                  }
                  if (state is UnSubscribed) {
                    ToastMessage.show(msg: appLocalizations.unSubscribed);
                  }
                },
                builder: (context, state) {
                  if (state is Loading<AssistantAnswer>) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return CustomButton(
                    text: appLocalizations.startlesson,
                    onPressed: () async {
                      final cubit = context.read<StudentLessonsCubit>();
                      await cubit.fetchStudentAccount();
                      final unit = GoRouter.of(context).state.extra as Books;
                      await cubit.startEmptyChat(unit: unit);
                    },
                  );
                },
              ),
              SizedBox(height: 8.h),
              CustomButton(
                text: AppLocalizations.of(context)!.lastLessons,
                buttonColor: Theme.of(context).colorScheme.secondary,
                textColor: Theme.of(context).colorScheme.onSecondary,
                onPressed: () => context.goNamed(StudentLessonsView.routeName),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
