import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/core/utils/error_handler/auth_error_handler.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/features/auth/data/model/otp_data.dart';
import 'package:iknow/features/auth/domin/repos/i_auth_service.dart';
import 'package:iknow/features/auth/presentation/views/update_password_view.dart';
import 'package:iknow/generated/app_localizations.dart';

class OTPManager extends ChangeNotifier {
  final IAuthService authService;
  OTPManager({required this.authService});
  final _context = AppRouter.navigationKey.currentContext!;
  final formKey = GlobalKey<FormState>();
  final ValueNotifier<bool> isLoading = ValueNotifier(false);
  late OTPData otpData;
  final f1 = TextEditingController();
  final f2 = TextEditingController();
  final f3 = TextEditingController();
  final f4 = TextEditingController();
  final f5 = TextEditingController();
  final f6 = TextEditingController();

  Future<void> sendOTPToUser({required OTPData otp}) async {
    await authService.sendOtp(otp: otp);
  }

  Future<void> resendOtp() async {
    await authService.sendOtp(otp: otpData);
  }

  String get verificationCode =>
      f1.text + f2.text + f3.text + f4.text + f5.text + f6.text;
  Future<void> verifyOtp({
    required Future<void> Function(AuthCredential credential) onSuccess,
    required Future<void> Function() onError,
  }) async {
    try {
      if (verificationCode.isEmpty) {
        ToastMessage.show(msg: AppLocalizations.of(_context)!.enterOtp);
        return;
      }
      isLoading.value = true;
      await verfiyPhone(onSuccess: onSuccess);
      isLoading.value = false;
    } on Exception catch (e) {
      isLoading.value = false;
      if (otpData.isSignUp) {
        await FirebaseAuth.instance.currentUser?.delete();
      }
      if (e is FirebaseAuthException) {
        AuthErrorHandler.showFirebaseAuthError(
          errorCode: e.code,
          context: _context,
        );
      }
    }
  }

  void navigateToUpdatePassword() {
    _context.goNamed(UpdatePasswordView.routeName);
  }

  Future<void> verfiyPhone({
    required Future<void> Function(AuthCredential credential) onSuccess,
  }) async {
    await authService.verifyOtp(
      smsCode: verificationCode,
      onSuccess: onSuccess,
    );
  }

  @override
  void dispose() {
    f1.dispose();
    f2.dispose();
    f3.dispose();
    f4.dispose();
    f5.dispose();
    f6.dispose();
    super.dispose();
  }
}
