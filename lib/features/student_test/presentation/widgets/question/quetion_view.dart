import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iknow/core/enums/quetion_type.dart';
import 'package:iknow/features/student_test/data/model/multiple_choise/multiple_choise_model.dart';
import 'package:iknow/features/student_test/presentation/manager/student_test_cubit.dart';
import 'package:iknow/features/student_test/presentation/widgets/question/complete_quetion.dart';
import 'package:iknow/features/student_test/presentation/widgets/question/multiple_choice.dart';

class QuetionView extends StatelessWidget {
  const QuetionView({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<StudentTestCubit>();
    final multipleChoiseModel = cubit.currentQuetion as MultipleChoiseModel;
    bool isCompletionQuestion =
        multipleChoiseModel.quetionType == QuetionType.completion;
    return isCompletionQuestion ? CompleteQuetionView() : MultipleChoiceView();
  }
}
