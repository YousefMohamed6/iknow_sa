import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/services/remote_config_service.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/utils/constants/app_values.dart';
import 'package:iknow/core/utils/routers/auth_routes.dart';
import 'package:iknow/core/utils/routers/parent_routes.dart';
import 'package:iknow/core/utils/routers/student_routes.dart';
import 'package:iknow/core/widgets/internet_activty.dart';
import 'package:iknow/features/onBoard/presentation/manager/onBoard_provider.dart';
import 'package:iknow/features/onBoard/presentation/views/onBoard_view.dart';
import 'package:iknow/features/splash/presentation/views/splash_view.dart';
import 'package:provider/provider.dart';
import 'package:upgrader/upgrader.dart';

class AppRouter {
  static final navigationKey = GlobalKey<NavigatorState>();
  static GoRouter routerConfig = GoRouter(
    routes: [
      ShellRoute(
        navigatorKey: navigationKey,
        builder: (context, state, child) {
          return InternetConnectivity(child: child);
        },
        routes: [
          GoRoute(
            path: SplashScreen.routeName,
            name: SplashScreen.routeName,
            builder: (context, state) {
              final isRequiredUpdate = RemoteConfigService.getBool(
                AppKeys.kIsRequiredUpdate,
              );
              final minAppVersion = RemoteConfigService.getString(
                AppKeys.kMinAppVersion,
              );
              final local = Localizations.localeOf(context).languageCode;
              return UpgradeAlert(
                showIgnore: false,
                showLater: !isRequiredUpdate,
                upgrader: Upgrader(
                  minAppVersion: minAppVersion,
                  countryCode: AppValues.countryCode,
                  languageCode: local,
                  durationUntilAlertAgain: Duration(seconds: 1),
                  messages: UpgraderMessages(code: local),
                ),
                child: const SplashScreen(),
              );
            },
          ),
          GoRoute(
            path: OnBoardView.routeName,
            name: OnBoardView.routeName,
            builder: (context, state) => ChangeNotifierProvider(
              create: (context) => OnBoardingProvider(),
              child: const OnBoardView(),
            ),
          ),
          ...AuthRoutes.routes,
          ...ParentRoutes.routes,
          ...StudentRoutes.routes,
        ],
      ),
    ],
  );
}
