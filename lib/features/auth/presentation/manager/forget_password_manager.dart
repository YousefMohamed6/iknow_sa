import 'package:country_picker/country_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/data/local_data_source/cache_service.dart';
import 'package:iknow/core/data/remote_data_source/database_keys.dart';
import 'package:iknow/core/enums/user_role.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/features/auth/data/model/otp_data.dart';
import 'package:iknow/features/auth/domin/repos/i_auth_repo.dart';
import 'package:iknow/features/auth/domin/repos/i_auth_service.dart';
import 'package:iknow/features/auth/presentation/views/login_view.dart';
import 'package:iknow/features/auth/presentation/views/otp_view.dart';
import 'package:iknow/features/auth/presentation/views/sign_up_view.dart';
import 'package:iknow/features/auth/presentation/views/update_password_view.dart';
import 'package:iknow/features/parent/presentation/views/parent_home_view.dart';
import 'package:iknow/generated/app_localizations.dart';

class ForgetPasswordManager extends ChangeNotifier {
  ForgetPasswordManager({required this.authRepo, required this.authService});
  final IAuthRepo authRepo;
  final IAuthService authService;
  final _context = AppRouter.navigationKey.currentContext!;
  final emailFormKey = GlobalKey<FormState>();
  final phoneFormKey = GlobalKey<FormState>();
  bool obscurePassword = true;
  final ValueNotifier<bool> isEmail = ValueNotifier(true);
  final ValueNotifier<bool> isLoading = ValueNotifier(false);

  final emailTextController = TextEditingController();
  final phoneTextController = TextEditingController();
  String _phoneCode = kDebugMode ? "20" : '966';
  String get phoneCode => "+$_phoneCode";
  set phoneCode(String value) {
    _phoneCode = value;
  }

  void selectPhoneCode(Country value) {
    phoneCode = value.phoneCode;
    notifyListeners();
  }

  Future<void> forgetPassword() async {
    isLoading.value = true;
    if (isEmail.value) {
      await forgetEmail();
    } else {
      await forgetPhone();
    }
    isLoading.value = false;
  }

  Future<void> forgetEmail() async {
    if (!emailFormKey.currentState!.validate()) return;
    final user = await authRepo.getUser(
      column: DatabaseKeys.email,
      value: emailTextController.text.trim().toLowerCase(),
    );
    if (user == null) {
      navigateToSignUp();
      return;
    }
    await authService.forgetEmailPassword(email: emailTextController.text);
    navigateToLogin();
    ToastMessage.show(msg: AppLocalizations.of(_context)!.emailSent);
  }

  Future<void> forgetPhone() async {
    if (!phoneFormKey.currentState!.validate()) return;
    final user = await authRepo.getUser(
      column: DatabaseKeys.phone,
      value: phoneCode + phoneTextController.text,
    );
    if (user == null) {
      navigateToSignUp();
      return;
    }
    final data = OTPData(
      phoneCode: phoneCode,
      phoneNumber: phoneTextController.text,
      isSignUp: false,
    );
    _context.pushNamed(
      OTPView.routeName,
      queryParameters: data.toJson(),
      extra: (AuthCredential credential) async {
        await FirebaseAuth.instance.signInWithCredential(credential);
        await saveUserRole();
        navigateToHome();
      },
    );
  }

  void navigateToUpdatePassword() {
    _context.goNamed(UpdatePasswordView.routeName);
  }

  void navigateToHome() {
    _context.goNamed(ParentHomeView.routeName);
  }

  Future<void> saveUserRole() async {
    await CacheService.saveString(AppKeys.kUserRole, UserRole.parent.name);
  }

  void navigateToSignUp() {
    _context.goNamed(SignUpView.routeName);
  }

  void navigateToLogin() {
    _context.goNamed(LoginView.routeName);
  }

  @override
  void dispose() {
    emailTextController.dispose();
    phoneTextController.dispose();
    super.dispose();
  }
}
