import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/utils/constants/app_values.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/custom_container.dart';
import 'package:iknow/core/widgets/dialogs/cancel_exam_dialog.dart';
import 'package:iknow/core/widgets/dialogs/delay_exam_dialog.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';
import 'package:iknow/features/student_data/presentation/widgets/custom_calender.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:intl/intl.dart';

class EditExamDateView extends StatelessWidget {
  const EditExamDateView({super.key});
  static String routeName = '/edit-exam-date';
  String _buildExamDateText(
    AppLocalizations appLocalizations,
    StudentDataCubit cubit,
  ) {
    final examDateTime = cubit.scheduledeExamStudent?.examDate;
    if (examDateTime == null) {
      return appLocalizations.noTestDate;
    }
    final formattedDate = DateFormat(AppValues.dateFormat).format(examDateTime);
    final formattedTime = DateFormat(AppValues.timeFormat).format(examDateTime);

    return "${appLocalizations.nextExamDate} $formattedDate ${appLocalizations.onHour} $formattedTime";
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final cubit = context.read<StudentDataCubit>();
    String dateTime = _buildExamDateText(appLocalizations, cubit);
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          appLocalizations.nextExamDate,
          style: theme.textTheme.titleMedium,
        ),
        actions: [CustomBackButton()],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          child: Column(
            children: [
              SizedBox(height: 16.h),
              CustomContainer(title: dateTime),
              CalenderWidget(),
              Spacer(),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: appLocalizations.cancelExam,
                      textColor: AppColors.errorColor,
                      borderColor: AppColors.errorColor,
                      buttonColor: theme.colorScheme.secondary,
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => BlocProvider.value(
                            value: cubit,
                            child: CancelExamDialog(),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: CustomButton(
                      text: appLocalizations.delayExam,
                      onPressed: () {
                        final examDate = cubit.scheduledeExamStudent?.examDate;
                        if (examDate == null) {
                          ToastMessage.show(
                            msg: AppLocalizations.of(context)!.selectDateError,
                          );
                          return;
                        }
                        if (examDate.isBefore(DateTime.now())) {
                          ToastMessage.show(
                            msg: AppLocalizations.of(context)!.selectPastDate,
                          );
                          return;
                        }
                        showDialog(
                          context: context,
                          builder: (context) => BlocProvider.value(
                            value: cubit,
                            child: DelayExamDialog(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
