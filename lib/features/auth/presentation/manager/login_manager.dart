import 'dart:io';

import 'package:bcrypt/bcrypt.dart';
import 'package:country_picker/country_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:iknow/core/data/local_data_source/cache_service.dart';
import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/data/remote_data_source/database_keys.dart';
import 'package:iknow/core/enums/user_role.dart';
import 'package:iknow/core/services/firebase_messaging_service.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/core/utils/error_handler/auth_error_handler.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/features/auth/data/model/otp_data.dart';
import 'package:iknow/features/auth/domin/repos/i_auth_repo.dart';
import 'package:iknow/features/auth/domin/repos/i_auth_service.dart';
import 'package:iknow/features/auth/presentation/views/login_view.dart';
import 'package:iknow/features/auth/presentation/views/otp_view.dart';
import 'package:iknow/features/auth/presentation/views/sign_up_view.dart';
import 'package:iknow/features/auth/presentation/widgets/login_with_phone_form.dart';
import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/parent/data/model/plan_model.dart/plan_model.dart';
import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';
import 'package:iknow/features/parent/presentation/views/parent_home_view.dart';
import 'package:iknow/features/parent/presentation/views/welcome_parent_view.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';
import 'package:iknow/features/student_home/presentation/views/student_home_view.dart';
import 'package:iknow/features/student_test/presentation/views/student_classification_view.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:ntp/ntp.dart';
import 'package:provider/provider.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:uuid/uuid.dart';

class LoginManager extends ChangeNotifier {
  final IAuthService authService;
  final IAuthRepo authRepo;
  LoginManager({required this.authService, required this.authRepo});
  final _context = AppRouter.navigationKey.currentContext!;
  final parentFormKey = GlobalKey<FormState>();
  final studentFormKey = GlobalKey<FormState>();
  ValueNotifier<bool> isParent = ValueNotifier(true);
  ValueNotifier<bool> isParentLoading = ValueNotifier(false);
  ValueNotifier<bool> isStudentLoading = ValueNotifier(false);
  ValueNotifier<bool> isGoogleLoading = ValueNotifier(false);
  ValueNotifier<bool> isAppleLoading = ValueNotifier(false);
  ValueNotifier<bool> isFacebookLoading = ValueNotifier(false);
  bool obscurePassword = true;
  final userNameTextController = TextEditingController();
  final emailTextController = TextEditingController();
  final phoneTextController = TextEditingController();
  final passwordTextController = TextEditingController();

  String _phoneCode = kDebugMode ? "20" : '966';
  String get phoneCode => "+$_phoneCode";
  set phoneCode(String value) {
    _phoneCode = value;
  } // =============== login  ===============

  void togglePassword() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  void selectPhoneCode(Country value) {
    phoneCode = value.phoneCode;
    notifyListeners();
  }

  Future<Parents?> fetchUserAccount() async {
    final user = await authRepo.getUser(
      column: DatabaseKeys.email,
      value: FirebaseAuth.instance.currentUser?.email ?? '',
    );
    if (user == null) {
      return null;
    } else {
      final now = await NTP.now();
      final deviceToken = await NotificationsService.instance.getDeviceToken();
      if (user.deviceToken != deviceToken) {
        final updatedUser = Parents(
          id: user.id,
          userId: user.userId,
          fullName: user.fullName,
          email: user.email,
          phone: user.phone,
          photoUrl: user.photoUrl,
          deviceToken: deviceToken,
          createdAt: user.createdAt,
          updatedAt: now,
        );
        await authRepo.updateUser(parent: updatedUser);
      }
      await saveUserRole();
      return user;
    }
  }

  Future<void> loginAsParent() async {
    if (parentFormKey.currentState?.validate() ?? false) {
      isParentLoading.value = true;
      await authService.loginWithEmail(
        email: emailTextController.text,
        password: passwordTextController.text,
      );
      final user = await fetchUserAccount();
      if (user == null) return;
      final isVerified =
          FirebaseAuth.instance.currentUser?.emailVerified ?? false;
      if (!isVerified) {
        throw FirebaseAuthException(
          code: FirebaseAuthExceptionKeys.kNotVerified,
        );
      } else {
        navigateToHome();
      }
      isParentLoading.value = false;
    }
  }

  Future<void> loginWithEmail() async {
    try {
      if (isParent.value) {
        await loginAsParent();
      } else {
        await loginAsStudent();
      }
    } on FirebaseAuthException catch (e) {
      isParentLoading.value = false;
      isStudentLoading.value = false;
      showErrorMessage(e);
    }
  }

  Future<void> loginAsStudent() async {
    if (studentFormKey.currentState?.validate() ?? false) {
      isStudentLoading.value = true;
      final userName = userNameTextController.text;
      final password = passwordTextController.text;
      final Students? student = await authRepo.getStudent(userName: userName);
      if (student == null) {
        throw FirebaseAuthException(
          code: FirebaseAuthExceptionKeys.kStudentNotFound,
        );
      }
      bool isMatch = BCrypt.checkpw(password, student.passwordHash);
      if (!isMatch) {
        throw FirebaseAuthException(
          code: FirebaseAuthExceptionKeys.kStudentNotFound,
        );
      }
      await saveUserRole();
      await SecureStorageService.instance.writeSecureData(
        key: AppKeys.kStudentId,
        value: student.id,
      );
      navigateToWelcomeScreen();
      isStudentLoading.value = false;
    }
  }

  final Uuid uuid = Uuid();
  Future<Parents> get parent async {
    final now = await NTP.now();
    await FirebaseAuth.instance.currentUser?.reload();
    return Parents(
      id: uuid.v4(),
      userId: FirebaseAuth.instance.currentUser?.uid ?? '',
      fullName: FirebaseAuth.instance.currentUser?.displayName ?? '',
      email:
          FirebaseAuth.instance.currentUser?.email ?? emailTextController.text,
      phone: FirebaseAuth.instance.currentUser?.phoneNumber ?? '',
      photoUrl: FirebaseAuth.instance.currentUser?.photoURL ?? '',
      deviceToken: await NotificationsService.instance.getDeviceToken(),
      createdAt: now,
      updatedAt: now,
    );
  }

  Future<void> signUpWithApple() async {
    try {
      final newParent = await parent;
      await authRepo.createUser(parent: newParent);
      await startTrial(parentId: newParent.id);
      navigateToWelcomeScreen();
    } on FirebaseAuthException catch (e) {
      AuthErrorHandler.showFirebaseAuthError(
        errorCode: e.code,
        context: _context,
      );
    } on SignInWithAppleAuthorizationException catch (e) {
      AuthErrorHandler.showAppleAuthError(error: e.code, context: _context);
    }
  }

  Future<void> signUpWithGoogle() async {
    try {
      final newParent = await parent;
      await authRepo.createUser(parent: newParent);
      await startTrial(parentId: newParent.id);
      navigateToWelcomeScreen();
    } on GoogleSignInException catch (_) {
      ToastMessage.show(msg: AppLocalizations.of(_context)!.processIsCancelled);
    } catch (e) {
      AuthErrorHandler.showFirebaseAuthError(
        errorCode: e.toString(),
        context: _context,
      );
    }
  }

  Future<void> signUpWithFacebook() async {
    try {
      final newParent = await parent;
      await authRepo.createUser(parent: newParent);
      await startTrial(parentId: newParent.id);
      navigateToWelcomeScreen();
    } on FirebaseAuthException catch (e) {
      AuthErrorHandler.showFirebaseAuthError(
        errorCode: e.code,
        context: _context,
      );
    } on SignInWithAppleAuthorizationException catch (e) {
      AuthErrorHandler.showAppleAuthError(error: e.code, context: _context);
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

  Future<void> loginWithGoogle() async {
    try {
      isGoogleLoading.value = true;
      await authService.loginWithGoogle();
      final user = await fetchUserAccount();
      if (user == null) {
        await signUpWithGoogle();
        isGoogleLoading.value = false;
      } else {
        isGoogleLoading.value = false;
        navigateToHome();
      }
    } on GoogleSignInException catch (_) {
      isGoogleLoading.value = false;
      ToastMessage.show(msg: AppLocalizations.of(_context)!.processIsCancelled);
    } catch (e) {
      showErrorMessage(FirebaseAuthException(code: e.toString()));
    }
  }

  Future<void> loginWithApple() async {
    try {
      isAppleLoading.value = true;
      await authService.loginWithApple();
      final user = await fetchUserAccount();
      if (user == null) {
        await signUpWithApple();
        isAppleLoading.value = false;
      } else {
        isAppleLoading.value = false;
        navigateToHome();
      }
    } on FirebaseAuthException catch (e) {
      isAppleLoading.value = false;
      showErrorMessage(e);
    } on SignInWithAppleAuthorizationException catch (e) {
      isAppleLoading.value = false;
      AuthErrorHandler.showAppleAuthError(error: e.code, context: _context);
    }
  }

  Future<void> loginWithFacebook() async {
    try {
      isFacebookLoading.value = true;
      await authService.loginWithFacebook();
      final user = await fetchUserAccount();
      if (user == null) {
        await signUpWithFacebook();
        isFacebookLoading.value = false;
      } else {
        isFacebookLoading.value = false;
        navigateToHome();
      }
    } on FirebaseAuthException catch (e) {
      isFacebookLoading.value = false;
      showErrorMessage(e);
    } catch (e) {
      isFacebookLoading.value = false;
      AuthErrorHandler.showFirebaseAuthError(
        errorCode: e.toString(),
        context: _context,
      );
    }
  }

  Future<void> loginWithPhone() async {
    await showModalBottomSheet(
      context: _context,
      isScrollControlled: true,
      builder: (_) => ChangeNotifierProvider.value(
        value: this,
        child: LoginWithPhoneBottomSheet(),
      ),
    );
  }

  Future<void> saveUserRole() async {
    await CacheService.saveString(
      AppKeys.kUserRole,
      isParent.value ? UserRole.parent.name : UserRole.student.name,
    );
  }

  void navigateToLogin() {
    _context.goNamed(LoginView.routeName);
  }

  void showErrorMessage(FirebaseAuthException e) {
    AuthErrorHandler.showFirebaseAuthError(
      errorCode: e.code,
      context: _context,
    );
  }

  void navigateToVerifyPhone() async {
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

  void navigateToWelcomeScreen() async {
    if (isParent.value) {
      _context.goNamed(WelcomeParentView.routeName);
    } else {
      _context.goNamed(StudentHomeView.routeName);
    }
  }

  void navigateToHome() {
    if (isParent.value) {
      _context.goNamed(ParentHomeView.routeName);
    } else {
      _context.goNamed(StudentClassificationView.routeName);
    }
  }

  void navigateToSignUp() {
    _context.goNamed(SignUpView.routeName);
  }

  @override
  void dispose() {
    userNameTextController.dispose();
    emailTextController.dispose();
    passwordTextController.dispose();
    phoneTextController.dispose();
    super.dispose();
  }
}
