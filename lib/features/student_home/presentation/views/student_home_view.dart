import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/data/local_data_source/cache_service.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/widgets/custom_student_appbar_title.dart';
import 'package:iknow/features/auth/presentation/views/login_view.dart';
import 'package:iknow/features/student_home/presentation/manager/student_home_cubit.dart';
import 'package:iknow/features/student_home/presentation/views/choose_subject_view.dart';
import 'package:iknow/features/student_home/presentation/widgets/student_select_card.dart';
import 'package:iknow/features/student_lessons/presentation/views/student_lessons_view.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';
import 'package:iknow/features/student_test/presentation/widgets/student_action_button.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class StudentHomeView extends StatefulWidget {
  const StudentHomeView({super.key});
  static String routeName = '/student/home';

  @override
  State<StudentHomeView> createState() => _StudentHomeViewState();
}

class _StudentHomeViewState extends State<StudentHomeView> {
  @override
  void initState() {
    super.initState();
    context.read<StudentHomeCubit>().initState();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: StudentAppBarTitle(
          student: context.watch<StudentHomeCubit>().studentData,
          textColor: Theme.of(context).colorScheme.onPrimary,
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        actions: [
          StudentActionButton(
            icon: Icons.message_outlined,
            color: Theme.of(context).colorScheme.onPrimary,
            onPressed: () {
              context.pushNamed(StudentLessonsView.routeName);
            },
          ),
          SizedBox(width: 4.w),
          StudentActionButton(
            icon: Icons.logout_outlined,
            color: Colors.red,
            onPressed: () async {
              await CacheService.instance.remove(AppKeys.kUserRole);
              if (context.mounted) {
                context.goNamed(LoginView.routeName);
              }
            },
          ),
          SizedBox(width: 4.w),
        ],
      ),
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          child: Column(
            children: [
              SizedBox(height: 96.h),
              Text(
                appLocalizations.areYouReady,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(color: Colors.white),
              ),
              SizedBox(height: 16.h),
              Text(
                appLocalizations.areYouReadyMessage,
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(color: Colors.white),
              ),
              SizedBox(height: 32.h),
              Stack(
                alignment: AlignmentDirectional.center,
                children: [
                  Image.asset(AppImages.circle),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: StudentSelectCard(
                          imagePath: AppImages.testIcon,
                          name: appLocalizations.test,
                          onPressed: () async {
                            navigateToSubjectsView(
                              isTest: true,
                              context: context,
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: StudentSelectCard(
                          imagePath: AppImages.lessonsIcon,
                          name: appLocalizations.lessons,
                          onPressed: () async {
                            navigateToSubjectsView(
                              isTest: false,
                              context: context,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void navigateToSubjectsView({
    required bool isTest,
    required BuildContext context,
  }) async {
    late List<Subjects> subjects;
    subjects = context.read<StudentHomeCubit>().subjects;
    if (subjects.isEmpty) {
      subjects = await context.read<StudentHomeCubit>().fetchSubjects();
    }
    context.pushNamed(
      ChooseSubjectView.routeName,
      extra: subjects,
      queryParameters: {AppKeys.kIsTest: isTest.toString()},
    );
  }
}
