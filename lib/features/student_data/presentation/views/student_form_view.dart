import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/exceptions/add_student_max_length_exception.dart';
import 'package:iknow/core/exceptions/invalid_student_data_exception.dart';
import 'package:iknow/core/exceptions/pick_image_exception.dart';
import 'package:iknow/core/exceptions/unique_user_name_exception.dart';
import 'package:iknow/core/utils/constants/app_validator.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/custom_container.dart';
import 'package:iknow/core/widgets/custom_pick_image_widget.dart';
import 'package:iknow/core/widgets/custom_text_field_with_lable.dart';
import 'package:iknow/core/widgets/dialogs/success_dialog.dart';
import 'package:iknow/core/widgets/full_name_text_field.dart';
import 'package:iknow/core/widgets/password_text_field.dart';
import 'package:iknow/features/student_data/data/model/student_dashboard/student_with_stats.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';
import 'package:iknow/features/student_data/presentation/widgets/student_form/age_menu.dart';
import 'package:iknow/features/student_data/presentation/widgets/student_form/grade_menu.dart';
import 'package:iknow/features/student_data/presentation/widgets/student_form/term_menu.dart';
import 'package:iknow/generated/app_localizations.dart';

class StudentFormView extends StatelessWidget {
  const StudentFormView({super.key});
  static const String routeName = '/student-form';
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cubit = context.watch<StudentDataCubit>();
    return BlocListener<StudentDataCubit, StudentDataState>(
      listener: (context, state) {
        if (state is Error<PickGalleryImageException>) {
          ToastMessage.show(
            msg: AppLocalizations.of(context)!.selectImageFailed,
          );
        }
        if (state is Error<InvalidStudentDataException>) {
          ToastMessage.show(msg: state.message);
        }
        if (state is Error<UniqueUserNameException>) {
          ToastMessage.show(
            msg: AppLocalizations.of(context)!.selectUniqueNameError,
          );
        }
        if (state is Error<AddStudentMaxLengthException>) {
          ToastMessage.show(msg: AppLocalizations.of(context)!.reachMaxLimit);
        }
        if (state is Success<StudentWithStats>) {
          showDialog(
            context: context,
            builder: (context) => SuccessDialog(
              title: AppLocalizations.of(context)!.saveInformationSuccess,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(
            cubit.isAdding
                ? AppLocalizations.of(context)!.addNewStudent
                : AppLocalizations.of(context)!.editStudent,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          actions: [
            CustomBackButton(
              onTap: () {
                context.pop();
                cubit.clear();
              },
            ),
          ],
        ),
        body: SafeArea(
          child: Form(
            key: cubit.formKey,
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
              children: [
                CustomContainer(
                  title: AppLocalizations.of(context)!.selectUniqueName,
                ),
                SizedBox(height: 16.h),
                BlocBuilder<StudentDataCubit, StudentDataState>(
                  buildWhen: (previous, current) => current is Success<File>,
                  builder: (context, state) {
                    return CustomPickImageWidget(
                      imageFile: cubit.imageFile,
                      imageUrl: cubit.isAdding
                          ? null
                          : cubit.selectedStudent?.data.photoUrl,
                      onTap: cubit.pickImageFromGalary,
                    );
                  },
                ),
                FullNameTextField(
                  fullNameTextController: cubit.studentNameController,
                ),
                SizedBox(height: 16.h),
                CustomTextFieldWithLable(
                  controller: cubit.studentUserNameController,
                  hintText: AppLocalizations.of(context)!.userNameError,
                  lableText: AppLocalizations.of(context)!.userName,
                  prefixIcon: Icon(Icons.person_outline, size: 20.w),
                  validator: (value) {
                    bool isValid = AppValidator.isValidUserName(value!);
                    if (!isValid) {
                      return AppLocalizations.of(context)!.userNameError;
                    } else {
                      return null;
                    }
                  },
                ),
                SizedBox(height: 16.h),
                GradeMenu(),
                SizedBox(height: 16.h),
                Row(
                  children: [
                    AgeMenu(),
                    SizedBox(width: 4.w),
                    TermMenu(),
                  ],
                ),
                SizedBox(height: 16.h),
                PasswordTextField(
                  passwordTextController: cubit.studentPasswordController,
                  obscurePassword: cubit.obscureText,
                  toggleObscure: cubit.toggleObscureText,
                ),
                SizedBox(height: 16.h),
                BlocBuilder<StudentDataCubit, StudentDataState>(
                  buildWhen: (previous, current) =>
                      current is Loading<StudentWithStats> ||
                      current is Success<StudentWithStats> ||
                      current is Error,
                  builder: (context, state) {
                    if (state is Loading) {
                      return Center(child: CircularProgressIndicator());
                    }
                    return CustomButton(
                      text: AppLocalizations.of(context)!.saveInformation,
                      onPressed: () async {
                        await cubit.saveInformation();
                      },
                    );
                  },
                ),
                SizedBox(height: 8.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CustomSubscriptionAccount extends StatelessWidget {
  const CustomSubscriptionAccount({
    super.key,
    required this.title,
    required this.color,
  });
  final String title;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(8.h),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: Colors.white),
          ),
        ),
        Triangle(color: color),
      ],
    );
  }
}

class Triangle extends StatelessWidget {
  final Color color;
  final double width;
  final double height;

  const Triangle({
    super.key,
    required this.color,
    this.width = 20,
    this.height = 10,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: TrianglePainter(color),
    );
  }
}

class TrianglePainter extends CustomPainter {
  final Color color;

  TrianglePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;

    final path = Path()
      ..moveTo(0, 0) // يسار فوق
      ..lineTo(size.width / 2, size.height) // رأس المثلث تحت
      ..lineTo(size.width, 0) // يمين فوق
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
