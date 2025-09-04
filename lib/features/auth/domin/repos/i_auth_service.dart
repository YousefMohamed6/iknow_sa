import 'package:firebase_auth/firebase_auth.dart';
import 'package:iknow/features/auth/data/model/otp_data.dart';

abstract interface class IAuthService {
  Future<void> loginWithEmail({
    required String email,
    required String password,
  });
  Future<void> loginWithPhone({
    required String phone,
  });
  Future<void> loginWithGoogle();
  Future<void> loginWithFacebook();
  Future<void> loginWithApple();
  Future<UserCredential> signUp({
    required String email,
    required String password,
  });

  Future<void> sendOtp({
    required OTPData otp,
  });
  Future<void> verifyOtp({
    required String smsCode,
    required Future<void> Function(AuthCredential credential) onSuccess,
  });
  Future<void> forgetEmailPassword({required String email});
  Future<void> updatePassword(String password);
  Future<void> signOut();
}
