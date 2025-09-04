import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/features/parent/data/model/subscriptions/subscriptions.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';
import 'package:iknow/features/student_home/domin/use_cases/fetch_student_data_use_case.dart';
import 'package:iknow/features/student_home/domin/use_cases/fetch_subjects_use_case.dart';
import 'package:iknow/features/student_home/domin/use_cases/fetch_subscription_status_use_case.dart';
import 'package:iknow/features/student_home/domin/use_cases/fetch_units_use_case.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';

part 'student_home_cubit.freezed.dart';
part 'student_home_state.dart';

class StudentHomeCubit extends Cubit<StudentHomeState> {
  final FetchStudentDataUseCase fetchStudentDataUseCase;
  final FetchSubjectsUseCase fetchSubjectsUseCase;
  final FetchUnitsUseCase fetchUnitsUseCase;
  final ValidateSubscriptionStatusUseCase validateSubscriptionStatus;
  Students? studentData;
  List<Subjects> subjects = [];
  List<Books> units = [];
  bool isActive = false;
  StudentHomeCubit({
    required this.fetchStudentDataUseCase,
    required this.fetchSubjectsUseCase,
    required this.fetchUnitsUseCase,
    required this.validateSubscriptionStatus,
  }) : super(StudentHomeState.initial());
  Future<void> initState() async {
    await fetchStudentData();
    await fetchSubscriptionStatus(studentData?.parentId ?? '');
  }

  Future<void> fetchStudentData() async {
    try {
      emit(StudentHomeState<Students>.loading());
      studentData = await fetchStudentDataUseCase.execute();
      emit(StudentHomeState<Students>.success(studentData!));
    } catch (e) {
      emit(StudentHomeState<Students>.error(e.toString()));
    }
  }

  Future<List<Subjects>> fetchSubjects() async {
    try {
      emit(StudentHomeState<List<Subjects>>.loading());
      subjects = await fetchSubjectsUseCase.execute(
        gradeId: studentData?.gradeId ?? '',
      );
      emit(StudentHomeState<List<Subjects>>.success(subjects));
      return subjects;
    } catch (e) {
      emit(StudentHomeState<List<Subjects>>.error(e.toString()));
      return [];
    }
  }

  Future<List<Books>> fetchUnits({required String subjectId}) async {
    try {
      emit(StudentHomeState<List<Books>>.loading());
      units = await fetchUnitsUseCase.execute(subjectId: subjectId);
      if (units.isEmpty) {
        emit(StudentHomeState<List<Books>>.empty());
      } else {
        emit(StudentHomeState<List<Books>>.success(units));
      }
      return units;
    } catch (e) {
      emit(StudentHomeState<List<Books>>.error(e.toString()));
      return [];
    }
  }

  Future<void> fetchSubscriptionStatus(String parentId) async {
    try {
      emit(StudentHomeState<Subscriptions>.loading());
      final subscription = await validateSubscriptionStatus.execute(parentId);
      isActive = subscription.isActive;
      emit(StudentHomeState<Subscriptions>.success(subscription));
    } catch (e) {
      emit(StudentHomeState<Subscriptions>.error(e.toString()));
    }
  }
}
