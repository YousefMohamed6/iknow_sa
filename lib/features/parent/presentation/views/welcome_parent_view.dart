import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/features/parent/presentation/views/add_parent_image_view.dart';
import 'package:iknow/features/parent/presentation/widgets/custom_dialog_view.dart';
import 'package:iknow/generated/app_localizations.dart';

class WelcomeParentView extends StatelessWidget {
  const WelcomeParentView({super.key});
  static const routeName = '/welcome-parent';
  @override
  Widget build(BuildContext context) {
    return CustomDialogView(
      closeIcon: SizedBox(height: 28.h),
      title: AppLocalizations.of(context)!.loginSuccess,
      message: AppLocalizations.of(context)!.loginSuccessMessage,
      imagePath: AppImages.subjectsIcon,
      buttonText: AppLocalizations.of(context)!.descoverFeatures,
      onPressed: () => context.goNamed(AddParentImageView.routeName),
    );
  }
}
