import 'package:get_it/get_it.dart';
import 'package:iknow/core/data/i_connection.dart';
import 'package:iknow/core/data/remote_data_source/remote_connection.dart';
import 'package:iknow/core/extentions/getit_extension.dart';
import 'package:iknow/core/services/firebase_storage_service.dart';
import 'package:iknow/core/services/image_picker_service.dart';
import 'package:iknow/features/parent/data/repos/parent_repo_impl.dart';
import 'package:iknow/features/parent/domain/repos/i_parent_repo.dart';
import 'package:iknow/features/parent/domain/use_cases/delete_account_use_case.dart';
import 'package:iknow/features/parent/domain/use_cases/fetch_all_notification_use_case.dart';
import 'package:iknow/features/parent/domain/use_cases/fetch_parent_data.dart';
import 'package:iknow/features/parent/domain/use_cases/fetch_parent_plan_use_case.dart';
import 'package:iknow/features/parent/domain/use_cases/fetch_plans_use_case.dart';
import 'package:iknow/features/parent/domain/use_cases/fetch_subscription_date_use_case.dart';
import 'package:iknow/features/parent/domain/use_cases/update_notification_use_case.dart';
import 'package:iknow/features/parent/domain/use_cases/update_parent_image_use_case.dart';
import 'package:iknow/features/parent/presentation/manager/parent/parent_cubit.dart';

class ParentDi {
  final sl = GetIt.instance;
  void initDi() {
    sl.registerLazySingletonSafely<IConnection>(() => RemoteConnection());
    sl.registerLazySingletonSafely<IParentRepo>(
      () => ParentRepoImpl(connection: sl<IConnection>()),
    );
    sl.registerLazySingletonSafely<FetchParentData>(
      () => FetchParentData(sl<IConnection>()),
    );
    sl.registerLazySingletonSafely<ImagePickerService>(
      () => ImagePickerService(),
    );
    sl.registerLazySingletonSafely<FirebaseStorageService>(
      () => FirebaseStorageService(),
    );
    sl.registerLazySingletonSafely<UpdateParentDataUseCase>(
      () => UpdateParentDataUseCase(sl<IParentRepo>()),
    );
    sl.registerLazySingletonSafely<FetchAllNotificationUseCase>(
      () => FetchAllNotificationUseCase(sl<IParentRepo>()),
    );
    sl.registerLazySingletonSafely<UpdateNotificationUseCase>(
      () => UpdateNotificationUseCase(sl<IParentRepo>()),
    );
    sl.registerLazySingletonSafely<FetchSubscriptionDataUseCase>(
      () => FetchSubscriptionDataUseCase(sl<IParentRepo>()),
    );

    sl.registerLazySingletonSafely<FetchPlansUseCase>(
      () => FetchPlansUseCase(sl<IParentRepo>()),
    );
    sl.registerLazySingletonSafely<DeleteAccountUseCase>(
      () => DeleteAccountUseCase(sl<IParentRepo>()),
    );
    sl.registerLazySingletonSafely<FetchParentPlanUseCase>(
      () => FetchParentPlanUseCase(sl<IParentRepo>()),
    );
    sl.registerLazySingletonSafely<ParentCubit>(
      () => ParentCubit(
        sl<FetchParentData>(),
        sl<ImagePickerService>(),
        sl<FirebaseStorageService>(),
        sl<UpdateParentDataUseCase>(),
        sl<FetchAllNotificationUseCase>(),
        sl<UpdateNotificationUseCase>(),
        sl<FetchSubscriptionDataUseCase>(),
        sl<FetchPlansUseCase>(),
        sl<DeleteAccountUseCase>(),
        sl<FetchParentPlanUseCase>(),
      ),
    );
  }
}
