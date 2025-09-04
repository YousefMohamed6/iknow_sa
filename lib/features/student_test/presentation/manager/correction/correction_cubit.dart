import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/data/local_data_source/secure_storage_service.dart';
import 'package:iknow/core/utils/constants/app_keys.dart';
import 'package:iknow/features/student_test/data/model/ai_generated_questions.dart';
import 'package:iknow/features/student_test/data/model/student_answer/student_answer.dart';
import 'package:iknow/features/student_test/domain/use_cases/fetch_student_answers.dart';
import 'package:iknow/features/student_test/domain/use_cases/fetch_student_questions.dart';

part 'correction_cubit.freezed.dart';
part 'correction_state.dart';

class CorrectionCubit extends Cubit<CorrectionState> {
  final FetchStudentAnswersUseCase fetchStudentAnswers;
  final FetchStudentQuestionsUseCase fetchStudentQuestions;
  CorrectionCubit(this.fetchStudentAnswers, this.fetchStudentQuestions)
    : super(CorrectionState.initial());
  List<Ai_Generated_Questions> quetions = [];
  List<Student_Answers> answers = [];
  int answerIndex = 0;
  Student_Answers get currentAnswer => answers[answerIndex];
  Ai_Generated_Questions get currentQuestion => quetions.firstWhere(
    (question) => question.id == currentAnswer.questionId,
  );
  Future<void> initState({required String questionSetId}) async {
    await fetchAnswers(questionSetId: questionSetId);
    await fetchQuestions(questionSetId: questionSetId);
    validateAnswer();
  }

  Future<void> fetchAnswers({required String questionSetId}) async {
    try {
      emit(CorrectionState<List<Student_Answers>>.loading());
      final studentId =
          await SecureStorageService.instance.readSecureData(
            AppKeys.kStudentId,
          ) ??
          '';
      answers = await fetchStudentAnswers.execute(
        studentId: studentId,
        questionSetId: questionSetId,
      );
      emit(CorrectionState<List<Student_Answers>>.success(answers));
    } on Exception catch (e) {
      emit(CorrectionState<List<Student_Answers>>.error(e.toString()));
    }
  }

  Future<void> fetchQuestions({required String questionSetId}) async {
    try {
      emit(CorrectionState<List<Ai_Generated_Questions>>.loading());
      quetions = await fetchStudentQuestions.execute(
        questionSetId: questionSetId,
      );
      emit(CorrectionState<List<Ai_Generated_Questions>>.success(quetions));
    } on Exception catch (e) {
      emit(CorrectionState<List<Ai_Generated_Questions>>.error(e.toString()));
    }
  }

  void nextQuestion() {
    emit(CorrectionState<int>.initial());
    if (answerIndex < answers.length - 1) answerIndex += 1;
    emit(CorrectionState<int>.success(answerIndex));
    validateAnswer();
  }

  void previousQuestion() {
    emit(CorrectionState<int>.initial());
    if (answerIndex > 0) answerIndex -= 1;
    emit(CorrectionState<int>.success(answerIndex));
    validateAnswer();
  }

  void validateAnswer() {
    emit(CorrectionState<Student_Answers>.initial());
    if (currentAnswer.selectedAnswer == null) {
      emit(CorrectionState<Student_Answers>.skipped());
    } else if (currentAnswer.isCorrect == true) {
      emit(CorrectionState<Student_Answers>.correct());
    } else {
      emit(CorrectionState<Student_Answers>.wrong());
    }
  }
}
