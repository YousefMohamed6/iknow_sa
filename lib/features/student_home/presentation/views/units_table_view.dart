import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/core/widgets/empty_widget.dart';
import 'package:iknow/features/student_home/presentation/manager/student_home_cubit.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_lessons/presentation/views/student_onboard_lesson.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/units/units_list_view.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/units/units_table_image.dart';
import 'package:iknow/features/student_test/presentation/views/all_quetions_view.dart';
import 'package:iknow/generated/app_localizations.dart';

class UnitsTableView extends StatefulWidget {
  const UnitsTableView({super.key});
  static const routeName = '/student/unitsTable';

  @override
  State<UnitsTableView> createState() => _UnitsTableViewState();
}

class _UnitsTableViewState extends State<UnitsTableView> {
  @override
  void initState() {
    super.initState();
    final subjectId = GoRouter.of(context).state.extra as String;
    context.read<StudentHomeCubit>().fetchUnits(subjectId: subjectId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          AppLocalizations.of(context)!.contentTable,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        actions: [CustomBackButton()],
      ),
      body: SafeArea(
        child: BlocBuilder<StudentHomeCubit, StudentHomeState>(
          builder: (context, state) {
            if (state is Loading<List<Books>>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is Empty<List<Books>>) {
              return EmptyWidget(
                imagePath: AppImages.subjectsIcon,
                title: AppLocalizations.of(context)!.emptyUnits,
                message: AppLocalizations.of(context)!.emptyUnitsMessage,
              );
            }
            if (state is Success<List<Books>>) {
              return UnitsList(units: state.data);
            }
            return Container();
          },
        ),
      ),
    );
  }
}

class UnitsList extends StatelessWidget {
  const UnitsList({super.key, required this.units});
  final List<Books> units;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
      child: Column(
        children: [
          UnitsTableImage(),
          SizedBox(height: 16.h),
          Expanded(
            child: UnitsListView(
              units: units,
              onTap: (unit) {
                final isTest = bool.parse(
                  GoRouter.of(
                        context,
                      ).state.uri.queryParameters[AppKeys.kIsTest] ??
                      false.toString(),
                );
                if (isTest) {
                  final cubit = context.read<StudentHomeCubit>();
                  if (cubit.isActive == false) {
                    ToastMessage.show(
                      msg: AppLocalizations.of(context)!.unSubscribed,
                    );
                  } else {
                    context.pushNamed(AllQuestionsView.routeName, extra: unit);
                  }
                } else {
                  context.pushNamed(
                    StudentOnBoardingLesson.routeName,
                    extra: unit,
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
