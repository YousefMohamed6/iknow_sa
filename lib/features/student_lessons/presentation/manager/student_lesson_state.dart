part of 'student_lesson_cubit.dart';

@freezed
class StudentLessonsState<T> with _$StudentLessonsState {
  const factory StudentLessonsState.initial() = Initial;
  const factory StudentLessonsState.loading() = Loading;
  const factory StudentLessonsState.success(T data) = Success;
  const factory StudentLessonsState.error(String message) = Error;
  const factory StudentLessonsState.empty() = Empty;
  const factory StudentLessonsState.failure() = Failure;
  const factory StudentLessonsState.unSubscribed() = UnSubscribed;
}
