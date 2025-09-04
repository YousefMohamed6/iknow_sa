import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart';
import 'package:iknow/features/parent/presentation/views/parent_home_view.dart';
import 'package:iknow/features/parent/presentation/widgets/custom_default_view.dart';
import 'package:iknow/generated/app_localizations.dart';

class AddParentImageView extends StatelessWidget {
  const AddParentImageView({super.key});
  static const routeName = '/parent/updateImage';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<ParentCubit, ParentState>(
        listener: (context, state) {
          if (state is Success<String>) {
            context.goNamed(ParentHomeView.routeName);
          }
        },
        buildWhen: (previous, current) =>
            current is Loading ||
            current is Success<String> ||
            current is Error,
        builder: (context, state) {
          if (state is Loading) {
            return const Center(child: CircularProgressIndicator());
          }
          return CustomDefaultView(
            title: AppLocalizations.of(context)!.addImage,
            message: AppLocalizations.of(context)!.addImageMessage,
            firstButtonText: AppLocalizations.of(context)!.addImage,
            imagePath: AppImages.iconHolder,
            onAddPressed: () async {
              await context.read<ParentCubit>().updateParentImage();
            },
            secondButtonText: AppLocalizations.of(context)!.skip,
            onSkipPressed: () => context.goNamed(ParentHomeView.routeName),
          );
        },
      ),
    );
  }
}
