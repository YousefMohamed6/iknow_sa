import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/features/onBoard/presentation/widgets/next_buuton.dart';
import 'package:iknow/features/onBoard/presentation/widgets/page_view.dart';
import 'package:iknow/features/onBoard/presentation/widgets/skip_button.dart';

class OnBoardView extends StatelessWidget {
  const OnBoardView({super.key});
  static const routeName = '/onBoard';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: CustomPageView()),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(children: [NextButton(), SkipButton()]),
            ),
          ],
        ),
      ),
    );
  }
}
