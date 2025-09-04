import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/data/local_data_source/cache_service.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/features/auth/presentation/views/login_view.dart';
import 'package:iknow/features/auth/presentation/views/sign_up_view.dart';

class OnBoardingProvider extends ChangeNotifier {
  final pageController = PageController(initialPage: 0);
  late bool isFristTime;
  Future<void> nextPage() async {
    if (pageController.page == 2) {
      navigateToSignUp();
      await CacheService.saveBool(AppKeys.isFristTimeParent, false);
      return;
    }
    await pageController.animateToPage(
      pageController.page!.toInt() + 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeIn,
    );
    notifyListeners();
  }

  void navigateToLogin() {
    final context = AppRouter.navigationKey.currentContext!;
    context.goNamed(LoginView.routeName);
  }

  void navigateToSignUp() {
    final context = AppRouter.navigationKey.currentContext!;
    context.goNamed(SignUpView.routeName);
  }

  Future<void> skip() async {
    if (pageController.page == 2) {
      navigateToLogin();
      await CacheService.saveBool(AppKeys.isFristTimeParent, false);
    } else {
      await pageController.animateToPage(
        2,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
    notifyListeners();
  }

  Future<void> init() async {
    isFristTime = await CacheService.getBool(AppKeys.isFristTimeParent);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
