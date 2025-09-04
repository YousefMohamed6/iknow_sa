import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/add_test_button.dart';
import 'package:iknow/features/student_lessons/presentation/views/chat_sessions_view.dart';
import 'package:iknow/features/student_home/presentation/views/student_home_view.dart';
import 'package:iknow/generated/app_localizations.dart';

class StudentLessonsView extends StatefulWidget {
  const StudentLessonsView({super.key});
  static const routeName = '/student/lessons';

  @override
  State<StudentLessonsView> createState() => _StudentLessonsViewState();
}

class _StudentLessonsViewState extends State<StudentLessonsView> {
  @override
  void initState() {
    super.initState();
    final sessionId = GoRouter.of(context).state.extra as String?;
    context.read<StudentLessonsCubit>().initState(sessionId: sessionId);
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          appLocalizations.explanationOfLessons,
          style: theme.textTheme.titleMedium,
        ),
        actions: [
          CustomBackButton(
            text: appLocalizations.mainPage,
            onTap: () => context.pushNamed(StudentHomeView.routeName),
          ),
        ],
      ),
      body: ChatSessionsView(),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: AddTestButton(),
    );
  }
}
