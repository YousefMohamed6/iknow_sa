import 'package:firebase_remote_config/firebase_remote_config.dart';

class RemoteConfigService {
  RemoteConfigService._();
  static final _instance = FirebaseRemoteConfig.instance;
  static Future<void> initialize() async {
    await FirebaseRemoteConfig.instance.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(minutes: 1),
        minimumFetchInterval: const Duration(hours: 1),
      ),
    );
    try {
      await _instance.fetchAndActivate();
    } catch (_) {}
  }

  static bool getBool(String key) {
    return _instance.getBool(key);
  }

  static String getString(String key) {
    return _instance.getString(key);
  }

  static int getInt(String key) {
    return FirebaseRemoteConfig.instance.getInt(key);
  }

  static double getDouble(String key) {
    return _instance.getDouble(key);
  }
}
