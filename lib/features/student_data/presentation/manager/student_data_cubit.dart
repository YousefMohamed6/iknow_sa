import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get_it/get_it.dart';
import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/enums/student/school_term.dart';
import 'package:iknow/core/exceptions/add_student_max_length_exception.dart';
import 'package:iknow/core/exceptions/invalid_student_data_exception.dart';
import 'package:iknow/core/exceptions/pick_image_exception.dart';
import 'package:iknow/core/exceptions/unique_user_name_exception.dart';
import 'package:iknow/core/extentions/hash_password.dart';
import 'package:iknow/core/extentions/term_data.dart';
import 'package:iknow/core/services/firebase_storage_service.dart';
import 'package:iknow/core/services/image_picker_service.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/core/widgets/dialogs/error_dialog.dart';
import 'package:iknow/features/student_data/data/model/grade_model/grade.dart';
import 'package:iknow/features/student_data/data/model/scheduled_exams/scheduled_exams.dart';
import 'package:iknow/features/student_data/data/model/student_dashboard/student_with_stats.dart';
import 'package:iknow/features/student_data/data/model/student_model/student.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_data/data/model/student_with_classification_model/student_with_classification.dart';
import 'package:iknow/features/student_data/domin/use_cases/add_student_use_case.dart';
import 'package:iknow/features/student_data/domin/use_cases/delete_student_use_case.dart';
import 'package:iknow/features/student_data/domin/use_cases/fetch_all_students.dart';
import 'package:iknow/features/student_data/domin/use_cases/fetch_grades.dart';
import 'package:iknow/features/student_data/domin/use_cases/fetch_scheduled_exams_use_case.dart';
import 'package:iknow/features/student_data/domin/use_cases/fetch_student_tests_use_case.dart';
import 'package:iknow/features/student_data/domin/use_cases/fetch_student_with_stats_use_case.dart';
import 'package:iknow/features/student_data/domin/use_cases/update_scheduled_exams_use_case.dart';
import 'package:iknow/features/student_data/domin/use_cases/update_student_use_case.dart';
import 'package:iknow/l10n.dart';
import 'package:ntp/ntp.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

part 'student_data_cubit.freezed.dart';
part 'student_data_state.dart';

class StudentDataCubit extends Cubit<StudentDataState> {
  final ImagePickerService _imagePickerService;
  final FirebaseStorageService _firebaseStorageService;
  final FetchAllStudents _fetchAllStudents;
  final AddStudentUseCase _addStudent;
  final UpdateStudentUseCase _updateStudent;
  final DeleteStudentUseCase _deleteStudent;
  final FetchStudentWithStatsUseCase _fetchStudentWithStats;
  final FetchStudentTestsUseCase _fetchStudentTests;
  final FetchAllGradesUseCase _fetchGrades;
  final FetchScheduledExamsUseCase _fetchScheduledExams;
  final UpdateScheduledExamsUseCase _updateScheduledExams;
  StudentDataCubit(
    this._imagePickerService,
    this._firebaseStorageService,
    this._fetchAllStudents,
    this._addStudent,
    this._updateStudent,
    this._deleteStudent,
    this._fetchStudentTests,
    this._fetchGrades,
    this._fetchStudentWithStats,
    this._fetchScheduledExams,
    this._updateScheduledExams,
  ) : super(StudentDataState.initial());
  final studentNameController = TextEditingController();
  final studentUserNameController = TextEditingController();
  final studentAgeController = TextEditingController();
  final studentGradeController = TextEditingController();
  final studentTermController = TextEditingController();
  final studentPasswordController = TextEditingController();
  Grades? selectedGrade;
  SchoolTerm? selectedTerm;
  final formKey = GlobalKey<FormState>();
  final context = AppRouter.navigationKey.currentContext!;
  AppLocalizations get appLocalizations => AppLocalizations.of(context)!;
  bool get isArabic => Localizations.localeOf(context).languageCode == 'ar';
  List<StudentWithClassification> students = [];
  List<Grades> grades = [];
  bool obscureText = true;
  bool isAdding = true;
  StudentWithStats? selectedStudent;
  Scheduled_Exams? scheduledeExamStudent;
  int maxStudent = 0;
  File? imageFile;
  final uuid = const Uuid();

  void toggleObscureText() {
    emit(StudentDataState<int>.initial());
    obscureText = !obscureText;
    emit(StudentDataState.success(obscureText));
  }

  void selectGrade(Grades value) {
    emit(StudentDataState<Grades>.initial());
    selectedGrade = value;
    studentGradeController.text = isArabic
        ? value.arabicName
        : value.englishName;
    emit(StudentDataState<Grades>.success(value));
  }

  void selectTerm(SchoolTerm value) {
    emit(StudentDataState<SchoolTerm>.initial());
    selectedTerm = value;
    studentTermController.text = value.termName();
    emit(StudentDataState<SchoolTerm>.success(value));
  }

  void selectAge(String value) {
    emit(StudentDataState<int>.initial());
    studentAgeController.text = value;
    emit(StudentDataState<int>.success(int.parse(value)));
  }

  Future<void> pickImageFromGalary() async {
    try {
      emit(StudentDataState<File>.loading());
      imageFile = await _imagePickerService.pickImageFromGallery();
      emit(StudentDataState<File>.success(imageFile!));
    } on PickGalleryImageException catch (e) {
      emit(StudentDataState<PickGalleryImageException>.error(e.toString()));
    } catch (e) {
      emit(StudentDataState<File>.error(e.toString()));
    }
  }

  void handleEditStudent() {
    if (selectedStudent == null) return;
    imageFile = null;
    isAdding = false;
    studentNameController.text = selectedStudent!.data.fullName;
    studentUserNameController.text = selectedStudent!.data.userName;
    studentAgeController.text = selectedStudent!.data.age.toString();
    selectedGrade = grades.firstWhere(
      (grade) => grade.id == selectedStudent!.data.gradeId,
    );
    studentGradeController.text = isArabic
        ? selectedGrade!.arabicName
        : selectedGrade!.englishName;
    studentTermController.text = selectedStudent!.data.term.termName();
    selectedTerm = selectedStudent?.data.term;
    studentPasswordController.clear();
  }

  Future<void> fetchStudents() async {
    try {
      emit(StudentDataState<List<StudentWithClassification>>.loading());
      students = await _fetchAllStudents.execute();
      if (students.isEmpty) {
        emit(StudentDataState<List<StudentWithClassification>>.empty());
        return;
      }
      emit(StudentDataState<List<StudentWithClassification>>.success(students));
    } on Exception catch (e) {
      emit(
        StudentDataState<List<StudentWithClassification>>.error(e.toString()),
      );
    }
  }

  Students get newStudent => Students(
    id: uuid.v4(),
    fullName: studentNameController.text,
    userName: studentUserNameController.text,
    gradeId: selectedGrade!.id,
    age: int.parse(studentAgeController.text),
    term: selectedTerm!,
    passwordHash: studentPasswordController.text.hashAsPassword(),
    parentId: FirebaseAuth.instance.currentUser!.uid,
    photoUrl: '',
    totalPoints: 0,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );
  void validateStudentData() {
    String errorMessage = '';
    if (studentAgeController.text.isEmpty) {
      errorMessage = appLocalizations.ageRequired;
    } else if (selectedGrade == null) {
      errorMessage = appLocalizations.gradeRequired;
    } else if (selectedTerm == null) {
      errorMessage = appLocalizations.termRequired;
    }
    throwIf(errorMessage.isNotEmpty, InvalidStudentDataException(errorMessage));
  }

  Students copyWith(Students oldStudent) => Students(
    id: oldStudent.id,
    fullName: studentNameController.text,
    userName: studentUserNameController.text,
    gradeId: selectedGrade!.id,
    age: int.parse(studentAgeController.text),
    term: selectedTerm!,
    passwordHash: studentPasswordController.text.isEmpty
        ? oldStudent.passwordHash
        : studentPasswordController.text.hashAsPassword(),
    parentId: FirebaseAuth.instance.currentUser?.uid ?? '',
    photoUrl: oldStudent.photoUrl,
    createdAt: oldStudent.createdAt,
    updatedAt: DateTime.now(),
    totalPoints: oldStudent.totalPoints,
  );
  Future<String?> uploadImageToFirebase({File? imageFile}) async {
    if (imageFile != null) {
      final imageUrl = await _firebaseStorageService.uploadImageToFirebase(
        file: imageFile,
        fileName: newStudent.userName,
      );
      return imageUrl;
    }
    return null;
  }

  Future<void> saveInformation() async {
    try {
      validateStudentData();
      String? imageUrl = await uploadImageToFirebase(imageFile: imageFile);
      if (isAdding) {
        await addStudent(imageUrl: imageUrl);
      } else {
        await updateStudent(imageUrl: imageUrl);
      }
    } on InvalidStudentDataException catch (e) {
      emit(StudentDataState<InvalidStudentDataException>.error(e.message));
    } on PostgrestException catch (e) {
      emit(StudentDataState<StudentWithStats>.error(e.toString()));
      int uniqueErrorCode = 23505;
      if (e.code == uniqueErrorCode.toString()) {
        emit(StudentDataState<UniqueUserNameException>.error(e.toString()));
      }
    } catch (e) {
      emit(StudentDataState<StudentWithStats>.error(e.toString()));
      showDialog(
        context: context,
        builder: (_) => ErrorDialog(onRetry: saveInformation),
      );
    }
  }

  Future<int> fetchParentMaxStudents() async {
    final parentMaxStudents =
        await SecureStorageService.instance.readSecureData(
          AppKeys.kMaxStudentsLength,
        ) ??
        '1';
    maxStudent = int.parse(parentMaxStudents);
    return maxStudent;
  }

  Future<void> addStudent({String? imageUrl}) async {
    try {
      if (!formKey.currentState!.validate()) return;
      final parentMaxStudents = await fetchParentMaxStudents();
      if (students.length == parentMaxStudents) {
        throw AddStudentMaxLengthException();
      }
      emit(StudentDataState<StudentWithStats>.loading());
      final student = newStudent;
      if (imageUrl != null) student.photoUrl = imageUrl;
      await _addStudent.execute(student: student);
      selectedStudent = StudentWithStats(data: student);
      students.add(
        StudentWithClassification(
          data: student,
          classificationLabel: appLocalizations.persitent,
          classificationImage: null,
        ),
      );
      emit(StudentDataState<StudentWithStats>.success(selectedStudent!));
      isAdding = false;
      if (students.isEmpty) {
        emit(StudentDataState<List<StudentWithClassification>>.empty());
      } else {
        emit(
          StudentDataState<List<StudentWithClassification>>.success(students),
        );
      }
    } on AddStudentMaxLengthException catch (e) {
      emit(StudentDataState<AddStudentMaxLengthException>.error(e.toString()));
    }
  }

  void clear() {
    imageFile = null;
    studentNameController.clear();
    studentUserNameController.clear();
    studentAgeController.clear();
    studentGradeController.clear();
    studentTermController.clear();
    studentPasswordController.clear();
    selectedGrade = null;
    selectedTerm = null;
  }

  Future<void> updateStudent({String? imageUrl}) async {
    if (studentPasswordController.text.isNotEmpty) {
      if (!formKey.currentState!.validate()) return;
    }
    emit(StudentDataState<StudentWithStats>.loading());
    final student = copyWith(selectedStudent!.data);
    if (imageUrl != null) student.photoUrl = imageUrl;
    await _updateStudent.execute(student: student);
    final index = students.indexWhere(
      (element) => selectedStudent!.data.id == element.data.id,
    );
    students[index].data = student;
    selectedStudent?.data = student;
    emit(StudentDataState<StudentWithStats>.success(selectedStudent!));
  }

  Future<void> deleteStudent() async {
    try {
      emit(StudentDataState<bool>.loading());
      await _deleteStudent.execute(student: selectedStudent!.data);
      students.removeWhere(
        (element) => element.data.id == selectedStudent!.data.id,
      );
      selectedStudent = null;
      isAdding = true;
      clear();
      emit(StudentDataState<bool>.success(true));
      if (students.isEmpty) {
        emit(StudentDataState<List<StudentWithClassification>>.empty());
      } else {
        emit(
          StudentDataState<List<StudentWithClassification>>.success(students),
        );
      }
    } on Exception catch (e) {
      emit(StudentDataState<bool>.error(e.toString()));
    }
  }

  Future<List<Student_Tests>> fetchStudentTests() async {
    try {
      emit(StudentDataState<List<Student_Tests>>.loading());
      final studentTest = await _fetchStudentTests.execute(
        selectedStudent?.data.id ?? '',
      );
      emit(StudentDataState<List<Student_Tests>>.success(studentTest));
      return studentTest;
    } catch (e) {
      emit(StudentDataState<List<Student_Tests>>.error(e.toString()));
      return [];
    }
  }

  Future<void> viewStudentProfile({required String studentId}) async {
    await fetchStudent(studentId);
    await fetchScheduledExamStudent();
  }

  Future<void> fetchStudent(String studentId) async {
    try {
      emit(StudentDataState<Students>.loading());
      selectedStudent = await _fetchStudentWithStats.execute(
        studentId: studentId,
      );
      emit(StudentDataState<Students>.success(selectedStudent!.data));
    } catch (e) {
      emit(StudentDataState<Students>.error(e.toString()));
    }
  }

  Future<void> fetchGrades() async {
    try {
      emit(StudentDataState<List<Grades>>.loading());
      grades = await _fetchGrades.execute();
      emit(StudentDataState<List<Grades>>.success(grades));
    } catch (e) {
      emit(StudentDataState<List<Grades>>.error(e.toString()));
    }
  }

  Future<void> fetchScheduledExamStudent() async {
    try {
      emit(StudentDataState<Scheduled_Exams>.loading());
      scheduledeExamStudent = await _fetchScheduledExams.execute(
        studentId: selectedStudent?.data.id ?? '',
      );
      emit(StudentDataState<Scheduled_Exams>.success(scheduledeExamStudent!));
    } catch (e) {
      emit(StudentDataState<Scheduled_Exams>.error(e.toString()));
    }
  }

  Future<void> delayNextTest() async {
    try {
      final now = await NTP.now();
      emit(StudentDataState<Scheduled_Exams>.loading());
      final scheduledExams = Scheduled_Exams(
        id: scheduledeExamStudent?.id ?? '',
        studentId: selectedStudent?.data.id ?? '',
        parentId: scheduledeExamStudent?.parentId ?? '',
        examDate: scheduledeExamStudent?.examDate,
        createdAt: scheduledeExamStudent?.createdAt ?? now,
        updatedAt: now,
      );
      await _updateScheduledExams.execute(scheduledExam: scheduledExams);
      emit(StudentDataState<Scheduled_Exams>.success(scheduledExams));
    } catch (e) {
      emit(StudentDataState<Scheduled_Exams>.error(e.toString()));
      showDialog(
        context: context,
        builder: (_) => ErrorDialog(onRetry: cancelNextTest),
      );
    }
  }

  Future<void> cancelNextTest() async {
    try {
      emit(StudentDataState<Scheduled_Exams>.loading());
      final now = await NTP.now();
      final scheduledExams = Scheduled_Exams(
        id: scheduledeExamStudent?.id ?? '',
        studentId: selectedStudent?.data.id ?? '',
        parentId: scheduledeExamStudent?.parentId ?? '',
        examDate: null,
        createdAt: scheduledeExamStudent?.createdAt ?? now,
        updatedAt: now,
      );
      scheduledeExamStudent = scheduledExams;
      await _updateScheduledExams.execute(scheduledExam: scheduledExams);
      emit(StudentDataState<Scheduled_Exams>.success(scheduledExams));
    } catch (e) {
      emit(StudentDataState<Scheduled_Exams>.error(e.toString()));
      showDialog(
        context: context,
        builder: (_) => ErrorDialog(onRetry: cancelNextTest),
      );
    }
  }
}
