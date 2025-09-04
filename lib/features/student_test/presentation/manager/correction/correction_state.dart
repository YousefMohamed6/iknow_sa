part of 'correction_cubit.dart';

@freezed
class CorrectionState<T> with _$CorrectionState {
  const factory CorrectionState.initial() = Initial;

  const factory CorrectionState.loading() = Loading;

  const factory CorrectionState.success(T data) = Success;

  const factory CorrectionState.error(String message) = Error;

  const factory CorrectionState.correct() = Correct;

  const factory CorrectionState.wrong() = Wrong;

  const factory CorrectionState.skipped() = Skipped;
}
