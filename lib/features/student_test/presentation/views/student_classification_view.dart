import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/data/local_data_source/cache_service.dart';
import 'package:iknow/core/extentions/test_name.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/widgets/custom_network_image.dart';
import 'package:iknow/core/widgets/custom_student_appbar_title.dart';
import 'package:iknow/core/widgets/empty_widget.dart';
import 'package:iknow/features/auth/presentation/views/login_view.dart';
import 'package:iknow/features/student_data/data/model/student_dashboard/student_with_stats.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_lessons/presentation/manager/student_lesson_cubit.dart';
import 'package:iknow/features/student_lessons/presentation/views/student_lessons_view.dart';
import 'package:iknow/features/student_test/presentation/widgets/student_action_button.dart';
import 'package:iknow/generated/app_localizations.dart';

class StudentClassificationView extends StatelessWidget {
  const StudentClassificationView({super.key});
  static const String routeName = '/student/classification';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: StudentAppBarTitle(
          student: context.watch<StudentLessonsCubit>().student?.data,
          textColor: Theme.of(context).colorScheme.onSecondary,
        ),
        actions: [
          StudentActionButton(
            icon: Icons.message_outlined,
            color: Theme.of(context).colorScheme.primary,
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
        ],
      ),
      body: const StudentHomeViewBody(),
    );
  }
}

class StudentHomeViewBody extends StatefulWidget {
  const StudentHomeViewBody({super.key});

  @override
  State<StudentHomeViewBody> createState() => _StudentHomeViewBodyState();
}

class _StudentHomeViewBodyState extends State<StudentHomeViewBody> {
  @override
  void initState() {
    super.initState();
    context.read<StudentLessonsCubit>()
      ..fetchStudentAccount()
      ..fetchStudentTests();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
        child: BlocBuilder<StudentLessonsCubit, StudentLessonsState>(
          buildWhen: (previous, current) =>
              current is Loading<StudentWithStats> ||
              current is Success<StudentWithStats> ||
              current is Error<StudentWithStats>,
          builder: (context, state) {
            if (state is Loading<StudentWithStats>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is Success<StudentWithStats>) {
              return ProgressPathView();
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }
}

class ProgressPathView extends StatelessWidget {
  const ProgressPathView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocBuilder<StudentLessonsCubit, StudentLessonsState>(
      buildWhen: (previous, current) =>
          current is Loading<List<Student_Tests>> ||
          current is Success<List<Student_Tests>> ||
          current is Error<List<Student_Tests>>,
      builder: (context, state) {
        if (state is Loading<List<Student_Tests>>) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is Success<List<Student_Tests>>) {
          final progressList = state.data;
          return IndexedStack(
            index: progressList.isEmpty ? 0 : 1,
            children: [
              EmptyWidget(
                imagePath: AppImages.testIcon,
                height: size.height * 0.15,
                width: size.width * 0.35,
                title: AppLocalizations.of(context)!.emptyExams,
                message: AppLocalizations.of(context)!.emptyExamsMessage,
              ),
              Classifications(progressList: progressList),
            ],
          );
        }
        return SizedBox();
      },
    );
  }
}

class Classifications extends StatelessWidget {
  const Classifications({super.key, required this.progressList});

  final List<Student_Tests> progressList;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: progressList.length,
      itemBuilder: (context, index) {
        final item = progressList[index];
        final isLast = index == progressList.length - 1;
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ProgressNode(item: item),
            if (!isLast) ConnectorLine(),
          ],
        );
      },
    );
  }
}

class ProgressNode extends StatelessWidget {
  const ProgressNode({super.key, required this.item});
  final Student_Tests item;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cubit = context.watch<StudentLessonsCubit>();
    return Directionality(
      textDirection: item.isRightGift ? TextDirection.rtl : TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (item.isWithGift)
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomNetworkImage(
                    imageUrl: cubit.student?.classificationImage ?? "",
                  ),
                  const SizedBox(height: 8),
                  Text(
                    cubit.student?.classificationLabel ?? "",
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
            ),
          if (item.isWithGift)
            Expanded(
              child: Container(
                margin: EdgeInsetsDirectional.only(bottom: 16.h, start: 4.w),
                height: 2.h,
                alignment: Alignment.center,
                color: Colors.black12,
              ),
            ),
          Column(
            children: [
              Image.asset(
                item.isCompleted ? AppImages.activeTest : AppImages.disableTest,
              ),
              SizedBox(width: 4.h),
              Text(
                cubit.studentTests
                    .indexWhere((element) => element.id == item.id)
                    .testName(),
                style: Theme.of(context).textTheme.titleSmall,
              ),
              SizedBox(height: 4.h),
            ],
          ),
          if (item.isWithGift)
            Expanded(flex: 2, child: SizedBox(width: size.width * 0.01)),
        ],
      ),
    );
  }
}

class ConnectorLine extends StatelessWidget {
  const ConnectorLine({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 34),
      child: Container(height: 30, width: 2, color: Colors.grey.shade300),
    );
  }
}

enum ProgressStatus { locked, completed }

enum ProgressItemType { test, testWithGift }
