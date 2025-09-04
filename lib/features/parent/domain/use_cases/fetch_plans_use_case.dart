import 'package:iknow/core/data/remote_data_source/database_keys.dart';
import 'package:iknow/features/parent/data/model/plan_model.dart/plan_model.dart';
import 'package:iknow/features/parent/domain/repos/i_parent_repo.dart';

class FetchPlansUseCase {
  final IParentRepo repo;
  FetchPlansUseCase(this.repo);
  Future<List<Plans>> execute() async {
    final plans = await repo.fetchPlans();
    plans.sort((a, b) => a.price.compareTo(b.price));
    plans.removeWhere((e) => e.productId == DatabaseKeys.kTrialProductId);
    return plans;
  }
}
