import 'package:flutter/material.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/features/onBoard/presentation/manager/onBoard_provider.dart';
import 'package:iknow/features/onBoard/presentation/widgets/onboard_item.dart';
import 'package:iknow/l10n.dart';
import 'package:provider/provider.dart';

class CustomPageView extends StatelessWidget {
  const CustomPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: context.read<OnBoardingProvider>().pageController,
      physics: NeverScrollableScrollPhysics(),
      children: [
        OnBoardItem(
          imagePath: AppImages.onBoarding1,
          title: AppLocalizations.of(context)!.onBoarding1,
          subTitle: AppLocalizations.of(context)!.onBoarding1_subTitle,
        ),
        OnBoardItem(
          imagePath: AppImages.onBoarding2,
          title: AppLocalizations.of(context)!.onBoarding2,
          subTitle: AppLocalizations.of(context)!.onBoarding2_subTitle,
        ),
        OnBoardItem(
          imagePath: AppImages.onBoarding3,
          title: AppLocalizations.of(context)!.onBoarding3,
          subTitle: AppLocalizations.of(context)!.onBoarding3_subTitle,
        ),
      ],
    );
  }
}
