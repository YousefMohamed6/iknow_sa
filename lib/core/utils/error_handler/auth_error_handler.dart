import 'package:flutter/material.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

sealed class AuthErrorHandler {
  static void showAppleAuthError({
    required AuthorizationErrorCode error,
    required BuildContext context,
  }) {
    late String message;
    switch (error) {
      case AuthorizationErrorCode.failed:
        message = AppLocalizations.of(context)!.somethingWentWrong;
      case AuthorizationErrorCode.invalidResponse:
        message = AppLocalizations.of(context)!.somethingWentWrong;
      case AuthorizationErrorCode.notHandled:
        message = AppLocalizations.of(context)!.somethingWentWrong;
      case AuthorizationErrorCode.notInteractive:
        message = AppLocalizations.of(context)!.somethingWentWrong;
      case AuthorizationErrorCode.matchedExcludedCredential:
        message = AppLocalizations.of(context)!.somethingWentWrong;
      case AuthorizationErrorCode.credentialExport:
        message = AppLocalizations.of(context)!.somethingWentWrong;
      case AuthorizationErrorCode.credentialImport:
        message = AppLocalizations.of(context)!.somethingWentWrong;
      case AuthorizationErrorCode.canceled:
        message = AppLocalizations.of(context)!.processIsCancelled;
      case AuthorizationErrorCode.unknown:
        message = AppLocalizations.of(context)!.somethingWentWrong;
    }
    ToastMessage.show(msg: message);
    return;
  }

  static void showFirebaseAuthError({
    required String errorCode,
    required BuildContext context,
  }) {
    late String message;
    switch (errorCode) {
      case FirebaseAuthExceptionKeys.kUserNotFound:
        AppLocalizations.of(context)!.userNotFound;
      case FirebaseAuthExceptionKeys.kEmailAlreadyInUse:
        message = AppLocalizations.of(context)!.emailAlreadyInUse;
      case FirebaseAuthExceptionKeys.kPasswordAlreadyInUse:
        message = AppLocalizations.of(context)!.phoneAlreadyInUse;
      case FirebaseAuthExceptionKeys.kInvalidCredential:
        message = AppLocalizations.of(context)!.invalidEmailorPassword;
      case FirebaseAuthExceptionKeys.kInvalidEmail:
        message = AppLocalizations.of(context)!.invalidEmailorPassword;
      case FirebaseAuthExceptionKeys.kInvalidVerificationCode:
        message = AppLocalizations.of(context)!.invalidVerificationCode;
      case FirebaseAuthExceptionKeys.kNotVerified:
        message = AppLocalizations.of(context)!.verifyAccount;
      case FirebaseAuthExceptionKeys.kStudentNotFound:
        message = AppLocalizations.of(context)!.studentLoginError;
      default:
        message = AppLocalizations.of(context)!.somethingWentWrong;
    }
    ToastMessage.show(msg: message);
  }
}
