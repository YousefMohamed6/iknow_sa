import 'package:get_it/get_it.dart';
import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/data/remote_data_source/remote_connection.dart';
import 'package:iknow/core/extentions/getit_extension.dart';
import 'package:iknow/core/services/firebase_auth_service.dart';
import 'package:iknow/features/auth/data/repos/auth_repo_impl.dart';
import 'package:iknow/features/auth/domin/repos/i_auth_repo.dart';
import 'package:iknow/features/auth/domin/repos/i_auth_service.dart';
import 'package:iknow/features/auth/presentation/manager/forget_password_manager.dart';

class ForgetPasswordDi {
  final sl = GetIt.instance;

  void initDi() {
    sl.registerSingletonSafely<IConnection>(
      RemoteConnection(),
    );
    sl.registerSingletonSafely<IAuthRepo>(
      AuthRepoImpl(
        connection: sl<IConnection>(),
      ),
    );
    sl.registerSingletonSafely<IAuthService>(
      FirebaseAuthService(),
    );
    sl.registerFactorySafely<ForgetPasswordManager>(
      () => ForgetPasswordManager(
        authRepo: sl<IAuthRepo>(),
        authService: sl<IAuthService>(),
      ),
    );
  }
}
