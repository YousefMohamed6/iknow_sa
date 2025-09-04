import 'package:iknow/features/parent/data/model/notification_model/notification_model.dart';
import 'package:iknow/features/parent/domain/repos/i_parent_repo.dart';

class UpdateNotificationUseCase {
  final IParentRepo _repo;
  UpdateNotificationUseCase(this._repo);

  Future<void> execute({required Notifications notification}) async {
    notification.isRead = true;
    await _repo.updateNotification(notification: notification);
  }
}
