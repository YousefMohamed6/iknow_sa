import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_test/data/model/ai_generated_questions.dart';
import 'package:iknow/features/student_test/presentation/manager/student_test_cubit.dart';
import 'package:iknow/features/student_test/presentation/views/student_onboard_finshed_test.dart';
import 'package:iknow/features/student_test/presentation/widgets/question/quetion_view.dart';

class AllQuestionsView extends StatefulWidget {
  const AllQuestionsView({super.key, required this.unit});
  static const String routeName = '/student/quetions';
  final Books unit;
  @override
  State<AllQuestionsView> createState() => _AllQuestionsViewState();
}

class _AllQuestionsViewState extends State<AllQuestionsView> {
  @override
  void initState() {
    super.initState();
    context.read<StudentTestCubit>().fetchQuestions(unitId: widget.unit.id);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StudentTestCubit>();
    return BlocConsumer(
      buildWhen: (previous, current) =>
          current is Loading<List<Ai_Generated_Questions>> ||
          current is Success<List<Ai_Generated_Questions>> ||
          current is Success<int> ||
          current is Error<List<Ai_Generated_Questions>>,
      builder: (context, state) {
        if (state is Loading) {
          return const Material(
              child: Center(child: CircularProgressIndicator()));
        } else if (state is Success) {
          return QuetionView();
        }
        return Material(child: const SizedBox.shrink());
      },
      listener: (context, state) {
        if (state is Success<bool> && state.data) {
          context.goNamed(StudentOnboardFinshedTest.routeName);
        }
      },
      bloc: cubit,
    );
  }
}
