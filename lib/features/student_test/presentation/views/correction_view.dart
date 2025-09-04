import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/extentions/letter_to_index.dart';
import 'package:iknow/core/extentions/quetion_name.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/custom_container.dart';
import 'package:iknow/core/widgets/empty_widget.dart';
import 'package:iknow/features/student_test/data/model/ai_generated_questions.dart';
import 'package:iknow/features/student_test/data/model/student_answer/student_answer.dart';
import 'package:iknow/features/student_test/presentation/manager/correction/correction_cubit.dart';
import 'package:iknow/generated/app_localizations.dart';

class CorrectionView extends StatefulWidget {
  const CorrectionView({super.key});
  static const String routeName = '/student/corrections';

  @override
  State<CorrectionView> createState() => _CorrectionViewState();
}

class _CorrectionViewState extends State<CorrectionView> {
  @override
  void initState() {
    super.initState();
    final state = GoRouter.of(context).state;
    context.read<CorrectionCubit>().initState(
      questionSetId: state.extra as String,
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cubit = context.read<CorrectionCubit>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.watch<CorrectionCubit>().answerIndex.questionName(),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        automaticallyImplyLeading: false,
        actions: [CustomBackButton()],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
        child: BlocBuilder<CorrectionCubit, CorrectionState>(
          builder: (context, state) {
            if (state is Loading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is Correct) {
              return CorrectView(currentQuestion: cubit.currentQuestion);
            }
            if (state is Wrong) {
              return WrongView(
                currentQuestion: cubit.currentQuestion,
                currentAnswer: cubit.currentAnswer,
              );
            }
            if (state is Skipped) {
              return SkipView(
                currentQuestion: cubit.currentQuestion,
                currentAnswer: cubit.currentAnswer,
              );
            } else {
              return EmptyWidget(
                title: AppLocalizations.of(context)!.noPlans,
                message: AppLocalizations.of(context)!.noPlansMessage,
              );
            }
          },
        ),
      ),
    );
  }
}

class NextButton extends StatelessWidget {
  const NextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final provider = context.read<CorrectionCubit>();
    return Expanded(
      child: CustomButton(
        text: AppLocalizations.of(context)!.nextQuestion,
        onPressed: () => provider.nextQuestion(),
        suffixIcon: isArabic
            ? Icons.keyboard_arrow_left_outlined
            : Icons.keyboard_arrow_right_outlined,
      ),
    );
  }
}

class PreviousButton extends StatelessWidget {
  const PreviousButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final provider = context.read<CorrectionCubit>();
    return Expanded(
      child: CustomButton(
        text: AppLocalizations.of(context)!.previousQuestion,
        onPressed: () => provider.previousQuestion(),
        prefixIcon: isArabic
            ? Icons.keyboard_arrow_right_outlined
            : Icons.keyboard_arrow_left_outlined,
        iconColor: Theme.of(context).colorScheme.onSecondary,
        textColor: Theme.of(context).colorScheme.onSecondary,
        buttonColor: Theme.of(context).colorScheme.secondary,
      ),
    );
  }
}

class CorrectView extends StatelessWidget {
  const CorrectView({super.key, required this.currentQuestion});
  final Ai_Generated_Questions currentQuestion;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomContainer(
          title: AppLocalizations.of(context)!.yourAnswerCorrect,
          color: Colors.green,
        ),
        SizedBox(height: 16.h),
        Text(
          currentQuestion.questionText,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 16.h),
        Text(
          AppLocalizations.of(context)!.availableChoices,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 16.h),
        ListView.builder(
          itemCount: currentQuestion.options.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.symmetric(vertical: 8.h),
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 12.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: Theme.of(context).colorScheme.onSecondary,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      currentQuestion.options[index],
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                  ),
                  if (currentQuestion.correctAnswer.toIndex() == index)
                    Stack(
                      children: [
                        Icon(
                          Icons.circle,
                          color: AppColors.successColor,
                          size: 20.w,
                        ),
                        Icon(Icons.check, size: 20.w),
                      ],
                    ),
                ],
              ),
            );
          },
        ),
        Spacer(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            PreviousButton(),
            SizedBox(width: 8.w),
            NextButton(),
          ],
        ),
      ],
    );
  }
}

class WrongView extends StatelessWidget {
  const WrongView({
    super.key,
    required this.currentQuestion,
    required this.currentAnswer,
  });
  final Ai_Generated_Questions currentQuestion;
  final Student_Answers currentAnswer;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomContainer(
          title: AppLocalizations.of(context)!.yourAnswerWrong,
          color: Theme.of(context).colorScheme.error,
        ),
        SizedBox(height: 16.h),
        Text(
          currentQuestion.questionText,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 16.h),
        Text(
          AppLocalizations.of(context)!.availableChoices,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 16.h),
        ListView.builder(
          itemCount: currentQuestion.options.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.symmetric(vertical: 8.h),
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 12.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: Theme.of(context).colorScheme.onSecondary,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      currentQuestion.options[index],
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                  ),
                  if (currentQuestion.correctAnswer.toIndex() == index)
                    Stack(
                      children: [
                        Icon(
                          Icons.circle,
                          color: AppColors.successColor,
                          size: 20.w,
                        ),
                        Icon(Icons.check, size: 20.w),
                      ],
                    ),
                  if (currentAnswer.selectedAnswer?.toIndex() == index)
                    Stack(
                      children: [
                        Icon(Icons.circle, size: 20.w),
                        Icon(
                          Icons.cancel,
                          color: AppColors.errorColor,
                          size: 20.w,
                        ),
                      ],
                    ),
                ],
              ),
            );
          },
        ),
        Spacer(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            PreviousButton(),
            SizedBox(width: 8.w),
            NextButton(),
          ],
        ),
      ],
    );
  }
}

class SkipView extends StatelessWidget {
  const SkipView({
    super.key,
    required this.currentQuestion,
    required this.currentAnswer,
  });
  final Ai_Generated_Questions currentQuestion;
  final Student_Answers currentAnswer;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomContainer(
          title: AppLocalizations.of(context)!.youSkipedThisQuestion,
          color: Colors.grey,
        ),
        SizedBox(height: 16.h),
        Text(
          currentQuestion.questionText,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 16.h),
        Text(
          AppLocalizations.of(context)!.availableChoices,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 16.h),
        ListView.builder(
          itemCount: currentQuestion.options.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.symmetric(vertical: 8.h),
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 12.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: Theme.of(context).colorScheme.onSecondary,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      currentQuestion.options[index],
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                  ),
                  if (index == currentAnswer.correctAnswer.toIndex())
                    Stack(
                      children: [
                        Icon(
                          Icons.circle,
                          color: AppColors.successColor,
                          size: 20.w,
                        ),
                        Icon(Icons.check, size: 20.w),
                      ],
                    ),
                ],
              ),
            );
          },
        ),
        Spacer(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            PreviousButton(),
            SizedBox(width: 8.w),
            NextButton(),
          ],
        ),
      ],
    );
  }
}
