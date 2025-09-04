import 'package:iknow/features/parent/data/model/parent_model/parent.dart';
import 'package:iknow/features/parent/domain/repos/i_parent_repo.dart';

class UpdateParentDataUseCase {
  final IParentRepo _parentRepo;
  UpdateParentDataUseCase(
    this._parentRepo,
  );

  Future<void> execute({required Parents parent}) async {
    await _parentRepo.updateParentData(parent: parent);
  }
}
