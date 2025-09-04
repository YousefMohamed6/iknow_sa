import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/core/theme/theme_data/dark_theme.dart';
import 'package:iknow/core/theme/theme_data/light_theme.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/features/parent/presentation/manager/settings/setting_bloc.dart';
import 'package:iknow/generated/app_localizations.dart';

class MyApp extends StatelessWidget {
  const MyApp._();
  static const _instance = MyApp._();
  factory MyApp() => _instance;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SettingsBloc()
        ..add(GetNotification())
        ..add(GetLocalization())
        ..add(GetTheme()),
      child: CutomMaterialApp(),
    );
  }
}

class CutomMaterialApp extends StatelessWidget {
  const CutomMaterialApp({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.watch<SettingsBloc>();
    return ScreenUtilInit(
      minTextAdapt: true,
      splitScreenMode: true,
      ensureScreenSize: true,
      builder: (_, child) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        locale: Locale(context.watch<SettingsBloc>().local),
        title: AppLocalizations.of(context)?.appName ?? 'IKnow',
        theme: bloc.isDarkMode ? darkTheme : lightTheme,
        routerConfig: AppRouter.routerConfig,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
  }
}
