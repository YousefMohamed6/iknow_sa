import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/enums/quetion_type.dart';
import 'package:iknow/core/exceptions/unselected_question_exception.dart';
import 'package:iknow/core/extentions/quetion_name.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/custom_container.dart';
import 'package:iknow/features/student_test/data/model/multiple_choise/multiple_choise_model.dart';
import 'package:iknow/features/student_test/presentation/manager/student_test_cubit.dart';
import 'package:iknow/features/student_test/presentation/widgets/question/skip_quetion_button.dart';
import 'package:iknow/features/student_test/presentation/widgets/question/text_choice.dart';
import 'package:iknow/generated/app_localizations.dart';

class MultipleChoiceView extends StatelessWidget {
  const MultipleChoiceView({super.key});

  String getTitle({required MultipleChoiseModel multipleChoiseModel}) {
    final context = AppRouter.navigationKey.currentContext!;
    switch (multipleChoiseModel.quetionType) {
      case QuetionType.mcq:
        return AppLocalizations.of(context)!.selectOneAnswer;
      case QuetionType.trueOrFalse:
        return AppLocalizations.of(context)!.answerRightOrWrong;
      case QuetionType.multipleChoiceWithImage:
        return AppLocalizations.of(context)!.selectTheRightImage;
      case QuetionType.completion:
        return AppLocalizations.of(context)!.completeTheBlankWithTheRightWord;
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cubit = context.read<StudentTestCubit>();
    final multipleChoiseModel = cubit.currentQuetion as MultipleChoiseModel;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          cubit.quetionIndex.questionName(),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        actions: [
          SkipQuetionButton(),
        ],
      ),
      body: BlocListener<StudentTestCubit, StudentTestState>(
        listener: (context, state) {
          if(state is Error<UnSelectedQuestionException>){
            ToastMessage.show(msg: AppLocalizations.of(context)!.selectAnswer);
          }
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomContainer(
                title: getTitle(
                  multipleChoiseModel: multipleChoiseModel,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                multipleChoiseModel.questionText,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              SizedBox(height: 16.h),
              Text(
                AppLocalizations.of(context)!.availableChoices,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: 16.h),
              GridView.builder(
                shrinkWrap: true,
                itemCount: multipleChoiseModel.options.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16.w,
                  mainAxisSpacing: 16.h,
                  childAspectRatio: 2,
                ),
                itemBuilder: (context, index) {
                  final choice = multipleChoiseModel.options[index];
                  return TextChoice(
                    choiceText: choice,
                    isSelected: index == cubit.selectedChoiceIndex,
                    onTap: () => cubit.changeChoiceIndex(index),
                  );
                },
              ),
              Spacer(),
              CustomButton(
                text: AppLocalizations.of(context)!.submitAnswer,
                onPressed: () => cubit.submitAnswer(),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
