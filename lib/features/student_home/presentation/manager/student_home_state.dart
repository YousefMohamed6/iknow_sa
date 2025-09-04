part of 'student_home_cubit.dart';

@freezed
class StudentHomeState<T> with _$StudentHomeState {
  const factory StudentHomeState.initial() = Initial;
  const factory StudentHomeState.loading() = Loading;
  const factory StudentHomeState.success(T data) = Success;
  const factory StudentHomeState.error(String message) = Error;
  const factory StudentHomeState.empty() = Empty;
}
