import 'dart:io';

import 'package:country_picker/country_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/data/local_data_source/cache_service.dart';
import 'package:iknow/core/data/remote_data_source/database_keys.dart';
import 'package:iknow/core/enums/user_role.dart';
import 'package:iknow/core/services/firebase_messaging_service.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/core/utils/error_handler/auth_error_handler.dart';
import 'package:iknow/features/auth/data/model/otp_data.dart';
import 'package:iknow/features/auth/domin/repos/i_auth_repo.dart';
import 'package:iknow/features/auth/domin/repos/i_auth_service.dart';
import 'package:iknow/features/auth/presentation/views/otp_view.dart';
import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/parent/data/model/plan_model.dart/plan_model.dart';
import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';
import 'package:iknow/features/parent/presentation/views/welcome_parent_view.dart';
import 'package:ntp/ntp.dart';
import 'package:uuid/uuid.dart';

class SignUpManager extends ChangeNotifier {
  final IAuthService authService;
  final IAuthRepo authRepo;
  SignUpManager({required this.authService, required this.authRepo});
  final _context = AppRouter.navigationKey.currentContext!;
  final formKey = GlobalKey<FormState>();
  ValueNotifier isLoading = ValueNotifier(false);
  final emailTextController = TextEditingController();
  final passwordTextController = TextEditingController();
  final cofimPasswordTextController = TextEditingController();
  final fullNameTextController = TextEditingController();
  final phoneTextController = TextEditingController();
  Future<void> saveUserRole() async {
    await CacheService.saveString(AppKeys.kUserRole, UserRole.parent.name);
  }

  bool obscurePassword = true;
  String _phoneCode = kDebugMode ? "20" : '966';
  String get phoneCode => "+$_phoneCode";
  set phoneCode(String value) {
    _phoneCode = value;
    notifyListeners();
  }

  void selectPhoneCode(Country value) {
    phoneCode = value.phoneCode;
    notifyListeners();
  }

  void togglePassword() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  final uuid = Uuid();
  Future<Parents> get parent async {
    final now = await NTP.now();
    await FirebaseAuth.instance.currentUser?.reload();
    return Parents(
      id: uuid.v4(),
      userId: FirebaseAuth.instance.currentUser?.uid ?? '',
      fullName:
          FirebaseAuth.instance.currentUser?.displayName ??
          fullNameTextController.text,
      email:
          FirebaseAuth.instance.currentUser?.email ?? emailTextController.text,
      phone: FirebaseAuth.instance.currentUser?.phoneNumber ?? '',
      photoUrl: FirebaseAuth.instance.currentUser?.photoURL ?? '',
      deviceToken: await NotificationsService.instance.getDeviceToken(),
      createdAt: now,
      updatedAt: now,
    );
  }

  Future<void> signUp() async {
    if (formKey.currentState?.validate() ?? false) {
      try {
        isLoading.value = true;
        await validateIsExist();
        if (phoneTextController.text.isEmpty) {
          await authService.signUp(
            email: emailTextController.text,
            password: passwordTextController.text,
          );
          await FirebaseAuth.instance.currentUser?.sendEmailVerification();
          await FirebaseAuth.instance.currentUser?.updateDisplayName(
            fullNameTextController.text,
          );
          await createUser();
          navigateToWelcomeScreen();
        } else {
          navigateToVerifyPhone(
            onSuccess: (AuthCredential credential) async {
              await authService.signUp(
                email: emailTextController.text,
                password: passwordTextController.text,
              );
              await FirebaseAuth.instance.currentUser?.updatePhoneNumber(
                credential as PhoneAuthCredential,
              );
              await FirebaseAuth.instance.currentUser?.sendEmailVerification();
              await FirebaseAuth.instance.currentUser?.updateDisplayName(
                fullNameTextController.text,
              );
              await createUser();
              navigateToWelcomeScreen();
            },
          );
        }
        isLoading.value = false;
      } on FirebaseAuthException catch (e) {
        isLoading.value = false;
        AuthErrorHandler.showFirebaseAuthError(
          errorCode: e.code,
          context: _context,
        );
      }
    }
  }

  Future<void> createUser() async {
    final newParent = await parent;
    await authRepo.createUser(parent: newParent);
    await startTrial(parentId: newParent.id);
    await saveUserRole();
  }

  Future<void> validateIsExist() async {
    final user = await authRepo.getUser(
      column: DatabaseKeys.email,
      value: emailTextController.text,
    );
    if (user != null) {
      await authService.signOut();
      throw FirebaseAuthException(code: FirebaseAuthExceptionKeys.kEmailExists);
    }
  }

  Future<void> startTrial({required String parentId}) async {
    final Plans plan = await authRepo.fetchTrialPlan();
    final DateTime now = await NTP.now();
    final Subscriptions trial = Subscriptions(
      id: uuid.v4(),
      parentId: parentId,
      planId: plan.id,
      startDate: now,
      platform: Platform.operatingSystem,
      endDate: now.add(Duration(days: plan.durationInDays)),
      isActive: true,
      isTrial: true,
      createdAt: now,
      updatedAt: now,
    );
    await authRepo.startTrial(subscription: trial);
  }

  void navigateToVerifyPhone({
    required Future<void> Function(AuthCredential credential) onSuccess,
  }) async {
    final data = OTPData(
      phoneCode: phoneCode,
      phoneNumber: phoneTextController.text,
      isSignUp: true,
    );
    _context.pushNamed(
      OTPView.routeName,
      queryParameters: data.toJson(),
      extra: onSuccess,
    );
  }

  void navigateToWelcomeScreen() {
    _context.goNamed(WelcomeParentView.routeName);
  }

  @override
  void dispose() {
    emailTextController.dispose();
    passwordTextController.dispose();
    phoneTextController.dispose();
    fullNameTextController.dispose();
    super.dispose();
  }
}
