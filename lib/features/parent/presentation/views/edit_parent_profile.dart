import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/custom_pick_image_widget.dart';
import 'package:iknow/core/widgets/dialogs/success_dialog.dart';
import 'package:iknow/core/widgets/full_name_text_field.dart';
import 'package:iknow/core/widgets/phone_text_field.dart';
import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart';
import 'package:iknow/l10n.dart';

class EditParentProfile extends StatelessWidget {
  const EditParentProfile({super.key});
  static const routeName = '/edit-parent-profile';
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    final cubit = context.watch<ParentCubit>();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          appLocalizations.editPersonalInfo,
          style: theme.textTheme.titleMedium,
        ),
        actions: [CustomBackButton()],
      ),
      body: Form(
        key: cubit.formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          children: [
            SizedBox(height: size.height * 0.15),
            CustomPickImageWidget(
              onTap: cubit.pickImageFromGalary,
              imageFile: cubit.imageFile,
              imageUrl: cubit.parent?.photoUrl,
            ),
            FullNameTextField(
              fullNameTextController: cubit.fullNameTextController,
            ),
            SizedBox(height: 16.h),
            PhoneTextField(
              onSelect: cubit.selectCountry,
              selectedCode: cubit.phoneCode,
              phoneTextController: cubit.phoneTextController,
            ),
            SizedBox(height: size.height * 0.15),
            BlocConsumer<ParentCubit, ParentState>(
              listener: (context, state) {
                if (state is Success<Parents>) {
                  showDialog(
                    context: context,
                    builder: (_) => SuccessDialog(
                      title: appLocalizations.saveInformationSuccess,
                    ),
                  );
                }
              },
              buildWhen: (previous, current) =>
                  current is Loading<Parents> ||
                  current is Success<Parents> ||
                  current is Error<Parents>,
              builder: (context, state) {
                if (state is Loading) {
                  return const Center(child: CircularProgressIndicator());
                }
                return CustomButton(
                  text: AppLocalizations.of(context)!.saveInformation,
                  onPressed: cubit.updateParent,
                );
              },
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}
