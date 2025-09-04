import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/services/audio_player_service.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/features/student_data/data/model/student_dashboard/student_with_stats.dart';
import 'package:iknow/features/student_data/data/model/student_tests_model/student_tests.dart';
import 'package:iknow/features/student_lessons/data/model/ai_answer_model/ai_answer_model.dart';
import 'package:iknow/features/student_lessons/data/model/chat_session_model/chat_session_model.dart';
import 'package:iknow/features/student_lessons/data/model/chat_sessions/chat_session.dart';
import 'package:iknow/features/student_lessons/data/model/message_evaluations/message_evaluations.dart';
import 'package:iknow/features/student_lessons/data/model/student_questiom_model/student_question_model.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/chat_with_ai_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/fetch_all_chats_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/fetch_lessons_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/fetch_student_data_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/fetch_student_tests_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/fetch_subjects_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/fetch_subscription_status_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/send_feedback_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/start_new_chat_use_case.dart';
import 'package:iknow/features/student_lessons/domain/use_cases/text_to_speech_use_case.dart';
import 'package:iknow/features/student_lessons/presentation/views/chat_view.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';
import 'package:iknow/generated/app_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

part 'student_lesson_cubit.freezed.dart';
part 'student_lesson_state.dart';

class StudentLessonsCubit extends Cubit<StudentLessonsState> {
  final FetchAllStudentTestsUseCase _fetchLStudentTests;
  final FetchStudentAccountUseCase _fetchStudentAccount;
  final FetchLessonsUseCase _fetchLessons;
  final FetchAllChatsUseCase _fetchAllChats;
  final ChatWithAiUseCase _chatWithAi;
  final StartNewChatUseCase _startNewChat;
  final FetchStudentSubjectsUseCase _fetchSubjects;
  final FetchSubscriptionStatusUseCase _fetchSubscriptionStatus;
  final TextToSpeechUseCase _textToSpeechUseCase;
  final SendFeedbackUseCase _sendFeedbackUseCase;
  StudentLessonsCubit(
    this._fetchStudentAccount,
    this._fetchLessons,
    this._fetchAllChats,
    this._chatWithAi,
    this._startNewChat,
    this._fetchLStudentTests,
    this._fetchSubjects,
    this._fetchSubscriptionStatus,
    this._textToSpeechUseCase,
    this._sendFeedbackUseCase,
  ) : super(StudentLessonsState.initial());
  StudentWithStats? student;
  List<Books> units = [];
  List<Chat_Sessions> chats = [];
  Chat_Sessions? selectedChat;
  List<Student_Tests> studentTests = [];
  List<Subjects> subjects = [];
  Books get unit => units.firstWhere((e) => e.id == selectedChat?.bookId);
  bool isBook = false;
  bool isActive = false;
  final messageTextController = TextEditingController();
  final pageNumberController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final ScrollController scrollController = ScrollController();
  final TextEditingController feedbackText = TextEditingController();
  Future<void> initState({String? sessionId}) async {
    await fetchStudentAccount();
    await fetchUnits();
    await fetchSubjects();
    await fetchChats();
    await fetchSubscriptionStatus(student?.data.parentId ?? '');
    // open new chat if sessionId is provided
    if (sessionId != null) {
      openNewChat(sessionId);
    }
  }

  Future<void> fetchStudentAccount() async {
    try {
      emit(StudentLessonsState<StudentWithStats>.loading());
      student = await _fetchStudentAccount.execute();
      emit(StudentLessonsState<StudentWithStats>.success(student!));
    } catch (e) {
      emit(StudentLessonsState<StudentWithStats>.error(e.toString()));
    }
  }

  Future<void> fetchStudentTests() async {
    try {
      emit(StudentLessonsState<List<Student_Tests>>.loading());
      studentTests = await _fetchLStudentTests.execute();
      emit(StudentLessonsState<List<Student_Tests>>.success(studentTests));
    } catch (e) {
      emit(StudentLessonsState<List<Student_Tests>>.error(e.toString()));
    }
  }

  Future<void> fetchSubjects() async {
    try {
      if (subjects.isNotEmpty) return;
      emit(StudentLessonsState<List<Subjects>>.loading());
      subjects = await _fetchSubjects.execute(
        gradeId: student?.data.gradeId ?? '',
      );
      emit(StudentLessonsState<List<Subjects>>.success(subjects));
    } catch (e) {
      emit(StudentLessonsState<List<Subjects>>.error(e.toString()));
    }
  }

  Future<void> fetchUnits() async {
    try {
      if (units.isNotEmpty) return;
      emit(StudentLessonsState<List<Books>>.loading());
      units = await _fetchLessons.execute();
      emit(StudentLessonsState<List<Books>>.success(units));
    } catch (e) {
      emit(StudentLessonsState<List<Books>>.error(e.toString()));
    }
  }

  Future<void> fetchChats() async {
    try {
      emit(StudentLessonsState<List<Chat_Sessions>>.loading());
      chats = await _fetchAllChats.execute();
      if (chats.isEmpty) {
        emit(StudentLessonsState<List<Chat_Sessions>>.empty());
      } else {
        emit(StudentLessonsState<List<Chat_Sessions>>.success(chats));
      }
    } catch (e) {
      emit(StudentLessonsState<List<Chat_Sessions>>.error(e.toString()));
    }
  }

  void selectChat(Chat_Sessions chat) {
    emit(StudentLessonsState<Chat_Sessions>.loading());
    selectedChat = chat..fullChat;
    emit(StudentLessonsState<Chat_Sessions>.success(chat));
  }

  StudentQuestion get question => StudentQuestion(
    studentId: selectedChat?.userId ?? '',
    sessionId: selectedChat?.id ?? '',
    question: messageTextController.text,
  );
  Future<void> chatWithAi() async {
    if (messageTextController.text.trim().isEmpty) return;
    try {
      emit(StudentLessonsState<StudentQuestion>.loading());
      if (isActive == false) {
        emit(StudentLessonsState<bool>.unSubscribed());
        return;
      }
      final newQuestion = question;
      _prepareForNewMessage(newQuestion);
      final answer = await _chatWithAi.execute(message: newQuestion);
      _addAnswerToChat(answer);
      _updateChatsList();
      emit(StudentLessonsState<StudentQuestion>.success(question));
    } catch (e) {
      emit(StudentLessonsState<StudentQuestion>.error(e.toString()));
    }
  }

  void _addAnswerToChat(AssistantAnswer answer) async {
    emit(StudentLessonsState<AssistantAnswer>.loading());
    selectedChat?.fullChat.add(answer.toChat());
    selectedChat?.updatedAt = DateTime.now();
    emit(StudentLessonsState<AssistantAnswer>.success(answer));
  }

  void _updateChatsList() {
    emit(StudentLessonsState<List<Chat_Sessions>>.loading());
    final index = chats.indexWhere((e) => e.id == selectedChat?.id);
    if (index != -1 && selectedChat != null) {
      chats[index].fullChat = selectedChat!.fullChat;
    }
    emit(StudentLessonsState<List<Chat_Sessions>>.success(chats));
  }

  void _prepareForNewMessage(StudentQuestion question) {
    selectedChat?.fullChat.add(question.toChat());
    messageTextController.clear();
    FocusManager.instance.primaryFocus?.unfocus();
    navigateToLastMessage();
  }

  void navigateToLastMessage() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scrollController.hasClients) return;
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOut,
      );
    });
  }

  void toggleIsBook(bool value) {
    emit(StudentLessonsState<bool>.initial());
    isBook = value;
    navigateToLastMessage();
    emit(StudentLessonsState<bool>.success(isBook));
  }

  Future<void> startNewChat({required Books unit}) async {
    try {
      emit(StudentLessonsState<AssistantAnswer>.loading());
      if (isActive == false) {
        emit(StudentLessonsState<bool>.unSubscribed());
        return;
      }
      final session = await _startNewChat.execute(
        student: student!.data,
        subject: subjects.firstWhere((e) => e.id == unit.subjectId),
        question: messageTextController.text.isEmpty
            ? AppLocalizations.of(
                AppRouter.navigationKey.currentContext!,
              )!.welcomeHome
            : messageTextController.text,
        pageNumber: int.tryParse(pageNumberController.text),
        unit: unit,
      );
      emit(StudentLessonsState<AssistantAnswer>.success(session));
      messageTextController.clear();
      pageNumberController.clear();
    } on FunctionException catch (e) {
      emit(StudentLessonsState<ChatSessionModel>.error(e.toString()));
    } catch (e) {
      emit(StudentLessonsState<AssistantAnswer>.error(e.toString()));
    }
  }

  Future<void> startEmptyChat({required Books unit}) async {
    try {
      emit(StudentLessonsState<AssistantAnswer>.loading());
      final student = await _fetchStudentAccount.execute();
      await fetchSubscriptionStatus(student.data.parentId);
      if (isActive == false) {
        emit(StudentLessonsState<bool>.unSubscribed());
        return;
      }
      final subjects = await _fetchSubjects.execute(
        gradeId: student.data.gradeId,
      );
      units = await _fetchLessons.execute();
      final context = AppRouter.navigationKey.currentContext!;
      final session = await _startNewChat.execute(
        student: student.data,
        subject: subjects.firstWhere((e) => e.id == unit.subjectId),
        question: AppLocalizations.of(context)!.welcomeHome,
        unit: unit,
      );
      emit(StudentLessonsState<AssistantAnswer>.success(session));
    } on FunctionException catch (e) {
      emit(StudentLessonsState<ChatSessionModel>.error(e.toString()));
    } catch (e) {
      emit(StudentLessonsState<AssistantAnswer>.error(e.toString()));
    }
  }

  void openNewChat(String sessionId) {
    final context = AppRouter.navigationKey.currentContext!;
    if (context.mounted) {
      context.pushNamed(
        ChatView.routeName,
        extra: this..selectedChat = chats.firstWhere((e) => e.id == sessionId),
      );
    }
  }

  Future<void> fetchSubscriptionStatus(String parentId) async {
    try {
      emit(StudentLessonsState<bool>.loading());
      isActive = await _fetchSubscriptionStatus.execute(parentId);
      emit(StudentLessonsState<bool>.success(isActive));
    } catch (e) {
      emit(StudentLessonsState<bool>.error(e.toString()));
    }
  }

  Future<void> textToSpeech(String message) async {
    try {
      emit(StudentLessonsState<File>.loading());
      final Uint8List bytes = await _textToSpeechUseCase.execute(text: message);
      final AudioPlayerService instance = AudioPlayerService();
      final base64 = base64Encode(bytes);
      final file = File.fromRawPath(bytes);
      await instance.playFromBase64(base64);
      emit(StudentLessonsState<File>.success(file));
    } catch (e) {
      emit(StudentLessonsState<File>.error(e.toString()));
    }
  }

  Future<void> sendFeedback1(String messageText) async {
    try {
      emit(StudentLessonsState<Message_Evaluations>.loading());
      final messageEvaluations = Message_Evaluations(
        id: Uuid().v4(),
        userId: student?.data.id ?? '',
        messageText: messageText,
        evaluation: '',
        sessionId: selectedChat?.id ?? '',
        createdAt: DateTime.now(),
        feedback: feedbackText.text,
      );
      feedbackText.clear();
      await _sendFeedbackUseCase.execute(messageEvaluations);
      emit(
        StudentLessonsState<Message_Evaluations>.success(messageEvaluations),
      );
    } catch (e) {
      emit(StudentLessonsState<Message_Evaluations>.error(e.toString()));
    }
  }

  @override
  Future<void> close() {
    messageTextController.dispose();
    pageNumberController.dispose();
    scrollController.dispose();
    return super.close();
  }
}
