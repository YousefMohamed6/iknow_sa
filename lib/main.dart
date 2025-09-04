import 'dart:async';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:iknow/core/utils/constants/app_initializer.dart';
import 'package:iknow/my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppInitializer().initialize();
  if (kReleaseMode) {
    runZonedGuarded(() {
      FlutterError.onError =
          FirebaseCrashlytics.instance.recordFlutterFatalError;
      runApp(MyApp());
    },
        (error, stack) => FirebaseCrashlytics.instance
            .recordError(error, stack, fatal: true));
  } else {
    runApp(MyApp());
  }
}
