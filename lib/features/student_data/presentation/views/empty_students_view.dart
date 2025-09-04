import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/extentions/to_arabic_numbers.dart';
import 'package:iknow/core/utils/constants/app_colors.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/widgets/custom_container.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart';
import 'package:iknow/features/parent/presentation/widgets/custom_default_view.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';
import 'package:iknow/features/student_data/presentation/views/student_form_view.dart';
import 'package:iknow/generated/app_localizations.dart';

class EmptyStudentsView extends StatelessWidget {
  const EmptyStudentsView({super.key});
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final expireDate =
        context.watch<ParentCubit>().subscription?.endDate ?? now;
    String title =
        "${appLocalizations.expiryDateMessage} ${((expireDate.difference(now))).inDays.toString().toArabicNumbers()} ${appLocalizations.day}";
    final theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;
    return Column(
      children: [
        SizedBox(height: 8.h),
        CustomContainer(
          title: title,
          color: isDarkMode ? theme.colorScheme.primary : AppColors.yellowColor,
        ),
        Spacer(),
        CustomDefaultView(
          title: AppLocalizations.of(context)!.noUsersFound,
          message: AppLocalizations.of(context)!.noUsersFoundMessage,
          firstButtonText: AppLocalizations.of(context)!.addStudent,
          imagePath: AppImages.usersHolder,
          icon: Icons.add,
          onAddPressed: () {
            context.read<StudentDataCubit>()
              ..isAdding = true
              ..clear();
            context.pushNamed(StudentFormView.routeName);
          },
          secondButtonText: AppLocalizations.of(context)!.reload,
          onSkipPressed: () {
            context.read<StudentDataCubit>().fetchStudents();
          },
        ),
        Spacer(),
      ],
    );
  }
}
