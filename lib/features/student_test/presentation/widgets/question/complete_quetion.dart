import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/custom_container.dart';
import 'package:iknow/features/student_test/data/model/multiple_choise/multiple_choise_model.dart';
import 'package:iknow/features/student_test/presentation/manager/student_test_cubit.dart';
import 'package:iknow/features/student_test/presentation/widgets/question/skip_quetion_button.dart';
import 'package:iknow/generated/app_localizations.dart';

class CompleteQuetionView extends StatelessWidget {
  const CompleteQuetionView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cubit = context.watch<StudentTestCubit>();
    final multipleChoiseModel = cubit.currentQuetion as MultipleChoiseModel;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          multipleChoiseModel.questionText,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        actions: [
          SkipQuetionButton(),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomContainer(
              title: AppLocalizations.of(context)!
                  .completeTheBlankWithTheRightWord,
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Text(
                  multipleChoiseModel.questionText,
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: TextField(
                    textAlign: TextAlign.center,
                    textAlignVertical: TextAlignVertical.center,
                    controller: TextEditingController(),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: '...',
                      hintStyle: TextStyle(
                        color: Theme.of(context).colorScheme.onSecondary,
                      ),
                    ),
                    // hintText: '...',
                  ),
                ),
              ],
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
    );
  }
}
