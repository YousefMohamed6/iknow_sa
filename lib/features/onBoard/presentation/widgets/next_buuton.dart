import 'package:flutter/material.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/features/onBoard/presentation/manager/onBoard_provider.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class NextButton extends StatelessWidget {
  const NextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OnBoardingProvider>();
    return CustomButton(
      text: provider.pageController.page == 2
          ? AppLocalizations.of(context)!.signUp
          : AppLocalizations.of(context)!.next,
      onPressed: context.read<OnBoardingProvider>().nextPage,
    );
  }
}
