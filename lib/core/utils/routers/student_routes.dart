import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/features/student_home/di/student_home_di.dart';
import 'package:iknow/features/student_home/presentation/manager/student_home_cubit.dart';
import 'package:iknow/features/student_home/presentation/views/choose_subject_view.dart';
import 'package:iknow/features/student_home/presentation/views/student_home_view.dart';
import 'package:iknow/features/student_home/presentation/views/units_table_view.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_lessons/di/student_lesson_di.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/features/student_lessons/presentation/views/add_chat_view.dart';
import 'package:iknow/features/student_lessons/presentation/views/chat_view.dart';
import 'package:iknow/features/student_lessons/presentation/views/student_lessons_view.dart';
import 'package:iknow/features/student_lessons/presentation/views/student_onboard_lesson.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';
import 'package:iknow/features/student_test/di/correction_di.dart';
import 'package:iknow/features/student_test/di/student_test_di.dart';
import 'package:iknow/features/student_test/presentation/manager/correction/correction_cubit.dart';
import 'package:iknow/features/student_test/presentation/manager/student_test_cubit.dart';
import 'package:iknow/features/student_test/presentation/views/all_quetions_view.dart';
import 'package:iknow/features/student_test/presentation/views/correction_view.dart';
import 'package:iknow/features/student_test/presentation/views/result_screen.dart';
import 'package:iknow/features/student_test/presentation/views/student_classification_view.dart';
import 'package:iknow/features/student_test/presentation/views/student_onboard_finshed_test.dart';
import 'package:iknow/features/student_test/presentation/views/student_onboard_test.dart';

abstract class StudentRoutes {
  static final navigatorKey = GlobalKey<NavigatorState>();
  static List<RouteBase> routes = [
    ShellRoute(
      navigatorKey: navigatorKey,
      builder: (context, state, child) {
        StudentHomeDi().initDi();
        StudentTestDi().initDi();
        StudentLessonDi().initDi();
        CorrectionDi().initDi();
        return MultiBlocProvider(
          providers: [
            BlocProvider.value(value: GetIt.instance<StudentHomeCubit>()),
            BlocProvider.value(value: GetIt.instance<StudentTestCubit>()),
            BlocProvider.value(value: GetIt.instance<StudentLessonsCubit>()),
          ],
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: StudentHomeView.routeName,
          name: StudentHomeView.routeName,
          builder: (context, state) {
            return const StudentHomeView();
          },
        ),
        GoRoute(
          path: ChooseSubjectView.routeName,
          name: ChooseSubjectView.routeName,
          builder: (context, state) {
            return ChooseSubjectView(subjects: state.extra as List<Subjects>);
          },
        ),
        GoRoute(
          path: StudentOnBoardingLesson.routeName,
          name: StudentOnBoardingLesson.routeName,
          builder: (context, state) {
            return StudentOnBoardingLesson();
          },
        ),
        GoRoute(
          path: StudentOnBoardingTest.routeName,
          name: StudentOnBoardingTest.routeName,
          builder: (context, state) {
            return StudentOnBoardingTest();
          },
        ),
        GoRoute(
          path: StudentClassificationView.routeName,
          name: StudentClassificationView.routeName,
          builder: (context, state) {
            return StudentClassificationView();
          },
        ),
        GoRoute(
          path: AllQuestionsView.routeName,
          name: AllQuestionsView.routeName,
          builder: (context, state) {
            final unit = state.extra as Books;
            return AllQuestionsView(unit: unit);
          },
        ),
        GoRoute(
          path: StudentOnboardFinshedTest.routeName,
          name: StudentOnboardFinshedTest.routeName,
          builder: (context, state) {
            return StudentOnboardFinshedTest();
          },
        ),
        GoRoute(
          path: StudentResultScreen.routeName,
          name: StudentResultScreen.routeName,
          builder: (context, state) {
            return StudentResultScreen();
          },
        ),
        GoRoute(
          path: UnitsTableView.routeName,
          name: UnitsTableView.routeName,
          builder: (context, state) {
            return UnitsTableView();
          },
        ),
        GoRoute(
          path: CorrectionView.routeName,
          name: CorrectionView.routeName,
          builder: (context, state) {
            return BlocProvider(
              create: (context) => GetIt.I<CorrectionCubit>(),
              child: CorrectionView(),
            );
          },
        ),
        GoRoute(
          path: StudentLessonsView.routeName,
          name: StudentLessonsView.routeName,
          builder: (context, state) {
            return StudentLessonsView();
          },
        ),
        GoRoute(
          path: ChatView.routeName,
          name: ChatView.routeName,
          builder: (context, state) {
            return ChatView();
          },
        ),
        GoRoute(
          path: AddChatView.routeName,
          name: AddChatView.routeName,
          builder: (context, state) {
            return AddChatView();
          },
        ),
      ],
    ),
  ];
}
