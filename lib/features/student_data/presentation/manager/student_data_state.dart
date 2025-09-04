part of 'student_data_cubit.dart';

@freezed
class StudentDataState<T> with _$StudentDataState {
  const factory StudentDataState.initial() = Initial;
  const factory StudentDataState.loading() = Loading;
  const factory StudentDataState.success(T data) = Success;
  const factory StudentDataState.empty() = Empty;
  const factory StudentDataState.error(String message) = Error;
}
