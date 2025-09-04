import 'package:iknow/features/parent/data/model/plan_model.dart/plan_model.dart';
import 'package:iknow/features/parent/domain/repos/i_parent_repo.dart';

class FetchParentPlanUseCase {
  final IParentRepo parentRepo;
  FetchParentPlanUseCase(this.parentRepo);

  Future<Plans> execute({required String planId}) async {
    final Plans plan = await parentRepo.fetchPlan(planId: planId);
    return plan;
  }
}
