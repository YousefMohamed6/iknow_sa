import 'package:iknow/features/parent/data/model/notification_model/notification_model.dart';
import 'package:iknow/features/parent/domain/repos/i_parent_repo.dart';

class FetchAllNotificationUseCase {
  final IParentRepo _repo;
  FetchAllNotificationUseCase(this._repo);
  Stream<List<Notifications>> execute({required String parentId}) =>
      _repo.getNotificationsStream(parentId: parentId);
}
