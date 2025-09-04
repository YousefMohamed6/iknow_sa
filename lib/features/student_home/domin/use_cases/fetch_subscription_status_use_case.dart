import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';
import 'package:iknow/features/student_home/domin/repos/i_student_home.dart';

class ValidateSubscriptionStatusUseCase {
  final IStudentHomeRepo repo;

  ValidateSubscriptionStatusUseCase(this.repo);

  Future<Subscriptions> execute(String parentFirebaseUid) async {
    final parent = await repo.fetchParentData(parentFirebaseUid);
    final subscription = await repo.fetchParentSubscription(parent.id);
    return subscription;
  }
}
