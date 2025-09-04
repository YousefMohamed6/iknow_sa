part of 'student_test_cubit.dart';

@freezed
class StudentTestState<T> with _$StudentTestState {
  const factory StudentTestState.initial() = Initial;
  const factory StudentTestState.loading() = Loading;
  const factory StudentTestState.success(T data) = Success;
  const factory StudentTestState.error(String message) = Error;
  const factory StudentTestState.empty() = Empty;
  const factory StudentTestState.failure() = Failure;
}
