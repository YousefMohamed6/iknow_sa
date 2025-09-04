import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/features/auth/data/model/otp_data.dart';
import 'package:iknow/features/auth/di/forget_password_di.dart';
import 'package:iknow/features/auth/di/login_di.dart';
import 'package:iknow/features/auth/di/otp_di.dart';
import 'package:iknow/features/auth/di/sign_up_di.dart';
import 'package:iknow/features/auth/di/update_password_di.dart';
import 'package:iknow/features/auth/presentation/manager/forget_password_manager.dart';
import 'package:iknow/features/auth/presentation/manager/login_manager.dart';
import 'package:iknow/features/auth/presentation/manager/otp_manager.dart';
import 'package:iknow/features/auth/presentation/manager/sign_up_manager.dart';
import 'package:iknow/features/auth/presentation/manager/update_password_manager.dart';
import 'package:iknow/features/auth/presentation/views/forget_password_view.dart';
import 'package:iknow/features/auth/presentation/views/login_view.dart';
import 'package:iknow/features/auth/presentation/views/otp_view.dart';
import 'package:iknow/features/auth/presentation/views/sign_up_view.dart';
import 'package:iknow/features/auth/presentation/views/update_password_view.dart';
import 'package:provider/provider.dart';

abstract class AuthRoutes {
  static List<GoRoute> get routes => [
        GoRoute(
          path: LoginView.routeName,
          name: LoginView.routeName,
          builder: (context, state) {
            LoginDi().initDi();
            return ChangeNotifierProvider(
              create: (context) => GetIt.instance<LoginManager>(),
              child: const LoginView(),
            );
          },
        ),
        GoRoute(
          path: SignUpView.routeName,
          name: SignUpView.routeName,
          builder: (context, state) {
            SignUpDi().initDi();
            return ChangeNotifierProvider(
              create: (context) => GetIt.instance<SignUpManager>(),
              child: const SignUpView(),
            );
          },
        ),
        GoRoute(
          path: ForgetPasswordView.routeName,
          name: ForgetPasswordView.routeName,
          builder: (context, state) {
            ForgetPasswordDi().initDi();
            return ChangeNotifierProvider(
              create: (context) => GetIt.instance<ForgetPasswordManager>(),
              child: const ForgetPasswordView(),
            );
          },
        ),
        GoRoute(
          path: OTPView.routeName,
          name: OTPView.routeName,
          builder: (context, state) {
            OTPDi().initDi();
            final data = state.uri.queryParameters;
            final otpData = OTPData.fromJson(data);
            return ChangeNotifierProvider(
              create: (context) => GetIt.instance<OTPManager>()
                ..otpData = otpData
                ..sendOTPToUser(otp: otpData),
              child: OTPView(
                onSuccess: state.extra as Future<void> Function(AuthCredential),
              ),
            );
          },
        ),
        GoRoute(
          path: UpdatePasswordView.routeName,
          name: UpdatePasswordView.routeName,
          builder: (context, state) {
            UpdatePasswordDi().initDi();
            return ChangeNotifierProvider(
              create: (context) => GetIt.instance<UpdatePasswordManager>(),
              child: const UpdatePasswordView(),
            );
          },
        ),
      ];
}
