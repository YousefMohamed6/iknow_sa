import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iknow/core/exceptions/unselected_question_exception.dart';
import 'package:iknow/core/extentions/letter_to_index.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_test/data/model/ai_generated_questions.dart';
import 'package:iknow/features/student_test/data/model/answer_model/answer_model.dart';
import 'package:iknow/features/student_test/data/model/multiple_choise/multiple_choise_model.dart';
import 'package:iknow/features/student_test/data/model/student_answer/student_answer.dart';
import 'package:iknow/features/student_test/domain/use_cases/fetch_correction_use_case.dart';
import 'package:iknow/features/student_test/domain/use_cases/fetch_quetions_use_case.dart';
import 'package:iknow/features/student_test/domain/use_cases/start_question_use_case.dart';
import 'package:iknow/features/student_test/domain/use_cases/submit_anwser_use_case.dart';

part 'student_test_cubit.freezed.dart';
part 'student_test_state.dart';

class StudentTestCubit extends Cubit<StudentTestState> {
  final FetchQuetionsUseCase _fetchQuetions;
  final StartQuestionUseCase _startQuestion;
  final SubmitAnswerUseCase _submitAnwser;
  final FetchCorrectionUseCase fetchCorrectionUseCase;
  StudentTestCubit(
    this._fetchQuetions,
    this._startQuestion,
    this._submitAnwser,
    this.fetchCorrectionUseCase,
  ) : super(StudentTestState.initial());
  int quetionIndex = 0;
  int correctAnswersCount = 0;
  int wrongAnswersCount = 0;
  int skippedAnswersCount = 0;
  int selectedChoiceIndex = -1;
  List<Ai_Generated_Questions> quetions = [];
  late Books selectedUnit;
  Ai_Generated_Questions get currentQuetion => quetions[quetionIndex];
  String questionSetId = '';
  Future<void> fetchQuestions({required String unitId}) async {
    try {
      emit(StudentTestState<List<Ai_Generated_Questions>>.loading());
      restData();
      quetions = await _fetchQuetions.execute(bookId: unitId);
      emit(StudentTestState<List<Ai_Generated_Questions>>.success(quetions));
    } catch (e) {
      emit(StudentTestState<List<Ai_Generated_Questions>>.error(e.toString()));
    }
  }

  void restData() {
    quetionIndex = 0;
    selectedChoiceIndex = -1;
    correctAnswersCount = 0;
    wrongAnswersCount = 0;
    skippedAnswersCount = 0;
    questionSetId = '';
  }

  Future<void> startQuestion({required String questionSetId}) async {
    try {
      emit(StudentTestState.loading());
      await _startQuestion.execute(questionSetId: questionSetId);
      emit(StudentTestState.success(true));
    } catch (e) {
      emit(StudentTestState.error(e.toString()));
    }
  }

  void toNextQuestion() {
    emit(StudentTestState.initial());
    quetionIndex++;
    selectedChoiceIndex = -1;
    emit(StudentTestState<int>.success(quetionIndex));
  }

  void changeChoiceIndex(int index) {
    if (index == selectedChoiceIndex) return;
    emit(StudentTestState.initial());
    selectedChoiceIndex = index;
    emit(StudentTestState<int>.success(selectedChoiceIndex));
  }

  void validateAnswer() {
    if (selectedChoiceIndex == -1) throw UnSelectedQuestionException();
    if (selectedChoiceIndex == currentQuetion.correctAnswer.toIndex()) {
      correctAnswersCount++;
    } else {
      wrongAnswersCount++;
    }
  }

  Future<void> skipQuestion() async {
    try {
      await submitToServer(isSkipped: true);
      skippedAnswersCount++;
      if (quetionIndex == quetions.length - 1) {
        emit(StudentTestState<bool>.success(true));
        return;
      }
      toNextQuestion();
    } catch (e) {
      emit(StudentTestState.error(e.toString()));
    }
  }

  Future<void> submitAnswer() async {
    try {
      emit(StudentTestState.loading());
      validateAnswer();
      await submitToServer();
      if (quetionIndex == 0) {
        await startQuestion(questionSetId: questionSetId);
      }
      if (quetionIndex == quetions.length - 1) {
        emit(StudentTestState<bool>.success(true));
        return;
      }
      toNextQuestion();
    } on UnSelectedQuestionException catch (e) {
      emit(StudentTestState<UnSelectedQuestionException>.error(e.toString()));
    } catch (e) {
      emit(StudentTestState.error(e.toString()));
    }
  }

  Future<void> submitToServer({bool isSkipped = false}) async {
    try {
      emit(StudentTestState<AnswerModel>.loading());
      final currentQuestion = quetions[quetionIndex] as MultipleChoiseModel;
      questionSetId = currentQuestion.questionSetId;
      final answer = await _submitAnwser.execute(
        selectedAnswer: isSkipped ? null : selectedChoiceIndex,
        questionId: currentQuestion.id,
      );
      emit(StudentTestState<AnswerModel>.success(answer));
    } on Exception catch (e) {
      emit(StudentTestState<AnswerModel>.error(e.toString()));
    }
  }

  Future<List<Student_Answers>> fetchCorrection() async {
    try {
      emit(StudentTestState<List<Student_Answers>>.loading());

      final correction = await fetchCorrectionUseCase.execute(
        questionSetId: questionSetId,
      );
      emit(StudentTestState<List<Student_Answers>>.success(correction));
      return correction;
    } catch (e) {
      emit(StudentTestState<List<Student_Answers>>.error(e.toString()));
      return [];
    }
  }
}
