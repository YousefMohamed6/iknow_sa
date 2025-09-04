import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/utils/constants/app_values.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/core/widgets/custom_network_image.dart';
import 'package:iknow/features/parent/domain/entites/student_data/student_data_model.dart';
import 'package:iknow/features/student_data/data/model/student_dashboard/student_with_stats.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';
import 'package:iknow/features/student_data/presentation/widgets/student_profile/student_data_row.dart';
import 'package:iknow/features/student_data/presentation/widgets/student_profile/student_settings.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:intl/intl.dart';

class StudentProfile extends StatelessWidget {
  const StudentProfile({super.key});
  static const routeName = '/student-profile';
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final cubit = context.watch<StudentDataCubit>();
    return BlocListener<StudentDataCubit, StudentDataState>(
      listener: (context, state) {
        if (state is Success<bool> && state.data) {
          context.pop();
          ToastMessage.show(
            msg: AppLocalizations.of(context)!.deleteStudentSuccess,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(
            appLocalizations.studentProfile,
            style: theme.textTheme.titleMedium,
          ),
          actions: [
            CustomBackButton(),
          ],
        ),
        body: BlocBuilder<StudentDataCubit, StudentDataState>(
          buildWhen: (previous, current) =>
              current is Success<StudentWithStats>,
          builder: (context, state) {
            return SafeArea(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                children: [
                  CustomNetworkImage(
                    imageUrl: cubit.selectedStudent?.data.photoUrl ?? '',
                    width: size.width * 0.25,
                    height: size.height * 0.15,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    cubit.selectedStudent?.data.userName ?? '',
                    style: theme.textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    cubit.selectedStudent?.data.fullName ?? '',
                    style: theme.textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  StudentDataRow(
                    first: StudentDataModel(
                      color: Theme.of(context).colorScheme.primary,
                      title: appLocalizations.studentOrder,
                      imageName: AppImages.studentOrder,
                      value:
                          cubit.selectedStudent?.studentRank.toString() ?? '',
                    ),
                    last: StudentDataModel(
                      color: AppColors.purpleColor,
                      imageName: AppImages.resultOfLastExam,
                      title: appLocalizations.resultOfLastExam,
                      value: cubit.selectedStudent?.studentRate == null
                          ? ''
                          : "${cubit.selectedStudent?.studentRate ?? '0'}%",
                    ),
                  ),
                  SizedBox(height: 16),
                  StudentDataRow(
                    first: StudentDataModel(
                      color: AppColors.greenColor,
                      imageName: AppImages.currentClassification,
                      title: appLocalizations.currentClassification,
                      value: cubit.selectedStudent?.classificationLabel ??
                          appLocalizations.persitent,
                    ),
                    last: StudentDataModel(
                      color: AppColors.yellowColor,
                      imageName: AppImages.dateOfLastExam,
                      title: appLocalizations.dateOfLastExam,
                      value: cubit.selectedStudent?.lastTestDate == null
                          ? ''
                          : DateFormat(AppValues.dateFormat).format(
                              cubit.selectedStudent!.lastTestDate!,
                            ),
                    ),
                  ),
                  SizedBox(height: 16),
                  StudentSettings(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
