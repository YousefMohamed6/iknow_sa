import 'package:flutter/material.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/core/widgets/dialogs/error_dialog.dart';
import 'package:iknow/core/widgets/dialogs/success_dialog.dart';
import 'package:iknow/features/auth/domin/repos/i_auth_service.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:provider/provider.dart';

class UpdatePasswordManager extends ChangeNotifier {
  final IAuthService authService;
  UpdatePasswordManager({required this.authService});
  final formKey = GlobalKey<FormState>();
  final passwordTextController = TextEditingController();
  final cofimPasswordTextController = TextEditingController();
  bool obscurePassword = true;
  void togglePassword() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  Future<void> updatePassword() async {
    final context = AppRouter.navigationKey.currentContext!;
    if (formKey.currentState?.validate() ?? false) {
      try {
        await authService.updatePassword(passwordTextController.text);
        await showDialog(
          context: context,
          builder: (_) => SuccessDialog(
            title: AppLocalizations.of(context)!.passwordChangedSuccessfully,
          ),
        );
      } catch (_) {
        await showDialog(
          context: context,
          builder: (_) => ChangeNotifierProvider.value(
            value: this,
            child: ErrorDialog(onRetry: updatePassword),
          ),
        );
      }
    }
  }
}
