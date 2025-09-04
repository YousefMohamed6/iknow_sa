part of 'parent_cubit.dart';

@freezed
class ParentState<T> with _$ParentState {
  const factory ParentState.initial() = Initial;
  const factory ParentState.loading() = Loading;
  const factory ParentState.success(T data) = Success;
  const factory ParentState.error(String message) = Error;
  const factory ParentState.empty() = Empty;
  const factory ParentState.deleteAccount(bool data) = DeleteAccount;
  const factory ParentState.subscripe(Plans product) = Subscripe;
}
