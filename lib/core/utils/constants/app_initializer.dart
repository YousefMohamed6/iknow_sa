import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:iknow/core/data/local_data_source/cache_service.dart';
import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/services/firebase_messaging_service.dart';
import 'package:iknow/core/services/in_app_purchase.dart';
import 'package:iknow/core/services/remote_config_service.dart';
import 'package:iknow/core/utils/helper/simple_bloc_obsever.dart';
import 'package:iknow/core/widgets/custom_error_widget.dart';
import 'package:iknow/firebase_options.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppInitializer {
  Future<void> initialize() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    await dotenv.load();
    await Supabase.initialize(
      url: dotenv.env['url'] ?? '',
      anonKey: dotenv.env['anonKey'] ?? '',
    );
    ErrorWidget.builder = (details) => CustomErrorWidget();
    await CacheService.initialize();
    await GoogleSignIn.instance.initialize();
    SecureStorageService.instance.initialize();
    await InAppPurchaseService.instance.initialize();
    await RemoteConfigService.initialize();
    await NotificationsService.instance.initialize();
    await ScreenUtil.ensureScreenSize();
    await FirebaseAppCheck.instance.activate(
      webProvider: ReCaptchaV3Provider('recaptcha-v3-key'),
      androidProvider: AndroidProvider.playIntegrity,
      appleProvider: AppleProvider.appAttestWithDeviceCheckFallback,
    );

    Bloc.observer = SimpleBlocObServer();
  }
}
