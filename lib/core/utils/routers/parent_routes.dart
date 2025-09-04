import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/features/parent/di/parent_service.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart';
import 'package:iknow/features/parent/presentation/views/add_parent_image_view.dart';
import 'package:iknow/features/parent/presentation/views/edit_parent_profile.dart';
import 'package:iknow/features/parent/presentation/views/notification_view.dart';
import 'package:iknow/features/parent/presentation/views/parent_home_view.dart';
import 'package:iknow/features/parent/presentation/views/parent_profile.dart';
import 'package:iknow/features/parent/presentation/views/subscription/error_receipt.dart';
import 'package:iknow/features/parent/presentation/views/subscription/subscription_deadline_view.dart';
import 'package:iknow/features/parent/presentation/views/subscription/subscription_end_date_view.dart';
import 'package:iknow/features/parent/presentation/views/subscription/subscription_view.dart';
import 'package:iknow/features/parent/presentation/views/subscription/succes_receipt.dart';
import 'package:iknow/features/parent/presentation/views/welcome_parent_view.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_data/di/student_data_di.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';
import 'package:iknow/features/student_data/presentation/views/edit_exam_date_view.dart';
import 'package:iknow/features/student_data/presentation/views/student_form_view.dart';
import 'package:iknow/features/student_data/presentation/views/student_profile.dart';
import 'package:iknow/features/student_data/presentation/views/student_tests_data_view.dart';
import 'package:iknow/features/student_data/presentation/views/student_tests_view.dart';
import 'package:iknow/features/student_data/presentation/views/student_view.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

abstract class ParentRoutes {
  static final navigatorKey = GlobalKey<NavigatorState>();
  static List<RouteBase> get routes => [
    ShellRoute(
      navigatorKey: navigatorKey,
      builder: (context, state, child) {
        ParentDi().initDi();
        StudentDataDi().initDi();
        return MultiBlocProvider(
          providers: [
            BlocProvider.value(value: GetIt.instance<ParentCubit>()),
            BlocProvider.value(value: GetIt.instance<StudentDataCubit>()),
          ],
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: ParentHomeView.routeName,
          name: ParentHomeView.routeName,
          builder: (context, state) {
            return ParentHomeView();
          },
        ),
        GoRoute(
          path: AddParentImageView.routeName,
          name: AddParentImageView.routeName,
          builder: (context, state) {
            return const AddParentImageView();
          },
        ),
        GoRoute(
          path: WelcomeParentView.routeName,
          name: WelcomeParentView.routeName,
          builder: (context, state) => const WelcomeParentView(),
        ),
        GoRoute(
          path: StudentView.routeName,
          name: StudentView.routeName,
          builder: (context, state) {
            return StudentView();
          },
        ),
        GoRoute(
          path: SubscriptionView.routeName,
          name: SubscriptionView.routeName,
          builder: (context, state) {
            return const SubscriptionView();
          },
        ),
        GoRoute(
          path: SubscriptionDeadlineView.routeName,
          name: SubscriptionDeadlineView.routeName,
          builder: (context, state) => const SubscriptionDeadlineView(),
        ),
        GoRoute(
          path: SubscriptionEndView.routeName,
          name: SubscriptionEndView.routeName,
          builder: (context, state) {
            return const SubscriptionEndView();
          },
        ),
        GoRoute(
          path: SuccessReceipt.routeName,
          name: SuccessReceipt.routeName,
          builder: (context, state) {
            return SuccessReceipt(
              purchaseDetails: state.extra as PurchaseDetails,
            );
          },
        ),
        GoRoute(
          path: FailReceipt.routeName,
          name: FailReceipt.routeName,
          builder: (context, state) {
            return FailReceipt(purchaseDetails: state.extra as PurchaseDetails);
          },
        ),
        GoRoute(
          path: NotificationView.routeName,
          name: NotificationView.routeName,
          builder: (context, state) {
            return const NotificationView();
          },
        ),
        GoRoute(
          path: ParentProfile.routeName,
          name: ParentProfile.routeName,
          builder: (context, state) {
            return const ParentProfile();
          },
        ),
        GoRoute(
          path: EditParentProfile.routeName,
          name: EditParentProfile.routeName,
          builder: (context, state) {
            return const EditParentProfile();
          },
        ),
      ],
    ),
    ShellRoute(
      builder: (context, state, child) {
        return BlocProvider.value(
          value: GetIt.instance<StudentDataCubit>(),
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: StudentFormView.routeName,
          name: StudentFormView.routeName,
          builder: (context, state) {
            return StudentFormView();
          },
        ),
        GoRoute(
          path: StudentProfile.routeName,
          name: StudentProfile.routeName,
          builder: (context, state) {
            return StudentProfile();
          },
        ),
        GoRoute(
          path: StudentTestsView.routeName,
          name: StudentTestsView.routeName,
          builder: (context, state) {
            return StudentTestsView(
              studentTests: state.extra as List<Student_Tests>,
            );
          },
        ),
        GoRoute(
          path: StudentTestsDataView.routeName,
          name: StudentTestsDataView.routeName,
          builder: (context, state) {
            return StudentTestsDataView(
              studentTests: state.extra as Student_Tests,
            );
          },
        ),
        GoRoute(
          path: EditExamDateView.routeName,
          name: EditExamDateView.routeName,
          builder: (context, state) {
            return const EditExamDateView();
          },
        ),
      ],
    ),
  ];
}
