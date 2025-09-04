import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';
import 'package:iknow/features/parent/domain/repos/i_parent_repo.dart';

class FetchSubscriptionDataUseCase {
  final IParentRepo _parentRepo;
  FetchSubscriptionDataUseCase(this._parentRepo);
  Future<Subscriptions> execute({required String parentId}) async {
    return await _parentRepo.fetchSubscription(parentId: parentId);
  }
}
