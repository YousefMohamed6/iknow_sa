import 'package:iknow/features/student_home/domin/repos/i_student_home.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';

class FetchUnitsUseCase {
  final IStudentHomeRepo _studentRepo;
  FetchUnitsUseCase(this._studentRepo);
  Future<List<Books>> execute({required String subjectId}) async {
    final units = await _studentRepo.fetchUnits(subjectId: subjectId);
    units.sort((Books a, Books b) => a.unitOrder.compareTo(b.unitOrder));
    return units;
  }
}
