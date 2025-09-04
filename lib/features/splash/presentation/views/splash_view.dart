import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/data/local_data_source/cache_service.dart';
import 'package:iknow/core/enums/user_role.dart';
import 'package:iknow/core/utils/constants/app_images.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/features/auth/presentation/views/login_view.dart';
import 'package:iknow/features/onBoard/presentation/views/onBoard_view.dart';
import 'package:iknow/features/parent/presentation/views/parent_home_view.dart';
import 'package:iknow/features/student_home/presentation/views/student_home_view.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const routeName = '/';
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _showImage = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 500), () async {
      setState(() {
        _showImage = true;
      });
      await checkLoginStatus();
    });
  }

  Future<void> checkLoginStatus() async {
    await Future.delayed(Duration(seconds: 3), () async {
      final userRole = await CacheService.getString(AppKeys.kUserRole) ?? '';
      try {
        await FirebaseAuth.instance.currentUser?.reload();
      } catch (_) {}
      final isFristTimeParent = await CacheService.getBool(
        AppKeys.isFristTimeParent,
      );
      if (isFristTimeParent) {
        context.goNamed(OnBoardView.routeName);
      } else if (FirebaseAuth.instance.currentUser?.emailVerified ?? false) {
        context.goNamed(ParentHomeView.routeName);
      } else if (userRole == UserRole.student.name) {
        context.goNamed(StudentHomeView.routeName);
      } else {
        context.goNamed(LoginView.routeName);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;
    final size = MediaQuery.of(context).size;
    final height = size.height;
    return Scaffold(
      body: Stack(
        children: [
          AnimatedPositioned(
            duration: Duration(seconds: 3),
            curve: Curves.easeOut,
            bottom: _showImage
                ? isTablet
                      ? 84.w
                      : height * 0.35
                : -300,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              AppImages.animatedBackground,
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            top: height * 0.1,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                AppImages.logo,
                fit: BoxFit.contain,
                width: MediaQuery.of(context).size.width,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
