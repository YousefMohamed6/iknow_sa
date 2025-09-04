import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:iknow/core/data/local_data_source/cache_service.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';

part 'setting_event.dart';
part 'setting_state.dart';

class SettingsBloc extends Bloc<SettingEvent, SettingsState> {
  bool isDarkMode = false;
  bool isShowNotification = true;
  String local = 'ar';
  SettingsBloc() : super(SettingInitial()) {
    //========================================
    on<GetLocalization>((event, emit) async {
      local = await CacheService.getString(AppKeys.local) ?? 'ar';
      emit(UpdateUI());
    });
    //========================================
    on<GetTheme>((event, emit) async {
      isDarkMode = await CacheService.getBool(
        AppKeys.isDarkMode,
        defaultIfNull: false,
      );
      emit(UpdateUI());
    });
    //========================================
    on<GetNotification>((event, emit) async {
      isShowNotification = await CacheService.getBool(
        AppKeys.isShowNotification,
        defaultIfNull: true,
      );
      emit(UpdateUI());
    });
    //========================================
    on<UpdateLocalization>((event, emit) async {
      local = event.local;
      await CacheService.saveString(AppKeys.local, local);
      emit(UpdateUI());
    });
    //========================================
    on<UpdateTheme>((event, emit) async {
      isDarkMode = !isDarkMode;
      await CacheService.saveBool(AppKeys.isDarkMode, isDarkMode);
      emit(UpdateUI());
    });
    //========================================
    on<UpdateNotification>((event, emit) async {
      isShowNotification = !isShowNotification;
      await CacheService.saveBool(
        AppKeys.isShowNotification,
        isShowNotification,
      );
      emit(UpdateUI());
    });
    //========================================
    on<SignOut>((event, emit) async {
      await CacheService.instance.remove(AppKeys.kUserRole);
      await FirebaseAuth.instance.signOut();
      await GoogleSignIn.instance.signOut();
    });
  }
}
