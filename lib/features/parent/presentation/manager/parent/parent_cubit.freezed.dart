// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'parent_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParentState<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParentState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ParentState<$T>()';
}


}

/// @nodoc
class $ParentStateCopyWith<T,$Res>  {
$ParentStateCopyWith(ParentState<T> _, $Res Function(ParentState<T>) __);
}


/// Adds pattern-matching-related methods to [ParentState].
extension ParentStatePatterns<T> on ParentState<T> {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial<T> value)?  initial,TResult Function( Loading<T> value)?  loading,TResult Function( Success<T> value)?  success,TResult Function( Error<T> value)?  error,TResult Function( Empty<T> value)?  empty,TResult Function( DeleteAccount<T> value)?  deleteAccount,TResult Function( Subscripe<T> value)?  subscripe,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Success() when success != null:
return success(_that);case Error() when error != null:
return error(_that);case Empty() when empty != null:
return empty(_that);case DeleteAccount() when deleteAccount != null:
return deleteAccount(_that);case Subscripe() when subscripe != null:
return subscripe(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial<T> value)  initial,required TResult Function( Loading<T> value)  loading,required TResult Function( Success<T> value)  success,required TResult Function( Error<T> value)  error,required TResult Function( Empty<T> value)  empty,required TResult Function( DeleteAccount<T> value)  deleteAccount,required TResult Function( Subscripe<T> value)  subscripe,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loading():
return loading(_that);case Success():
return success(_that);case Error():
return error(_that);case Empty():
return empty(_that);case DeleteAccount():
return deleteAccount(_that);case Subscripe():
return subscripe(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial<T> value)?  initial,TResult? Function( Loading<T> value)?  loading,TResult? Function( Success<T> value)?  success,TResult? Function( Error<T> value)?  error,TResult? Function( Empty<T> value)?  empty,TResult? Function( DeleteAccount<T> value)?  deleteAccount,TResult? Function( Subscripe<T> value)?  subscripe,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Success() when success != null:
return success(_that);case Error() when error != null:
return error(_that);case Empty() when empty != null:
return empty(_that);case DeleteAccount() when deleteAccount != null:
return deleteAccount(_that);case Subscripe() when subscripe != null:
return subscripe(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( T data)?  success,TResult Function( String message)?  error,TResult Function()?  empty,TResult Function( bool data)?  deleteAccount,TResult Function( Plans product)?  subscripe,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Success() when success != null:
return success(_that.data);case Error() when error != null:
return error(_that.message);case Empty() when empty != null:
return empty();case DeleteAccount() when deleteAccount != null:
return deleteAccount(_that.data);case Subscripe() when subscripe != null:
return subscripe(_that.product);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( T data)  success,required TResult Function( String message)  error,required TResult Function()  empty,required TResult Function( bool data)  deleteAccount,required TResult Function( Plans product)  subscripe,}) {final _that = this;
switch (_that) {
case Initial():
return initial();case Loading():
return loading();case Success():
return success(_that.data);case Error():
return error(_that.message);case Empty():
return empty();case DeleteAccount():
return deleteAccount(_that.data);case Subscripe():
return subscripe(_that.product);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( T data)?  success,TResult? Function( String message)?  error,TResult? Function()?  empty,TResult? Function( bool data)?  deleteAccount,TResult? Function( Plans product)?  subscripe,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Success() when success != null:
return success(_that.data);case Error() when error != null:
return error(_that.message);case Empty() when empty != null:
return empty();case DeleteAccount() when deleteAccount != null:
return deleteAccount(_that.data);case Subscripe() when subscripe != null:
return subscripe(_that.product);case _:
  return null;

}
}

}

/// @nodoc


class Initial<T> implements ParentState<T> {
  const Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ParentState<$T>.initial()';
}


}




/// @nodoc


class Loading<T> implements ParentState<T> {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ParentState<$T>.loading()';
}


}




/// @nodoc


class Success<T> implements ParentState<T> {
  const Success(this.data);
  

 final  T data;

/// Create a copy of ParentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessCopyWith<T, Success<T>> get copyWith => _$SuccessCopyWithImpl<T, Success<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Success<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'ParentState<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessCopyWith<T,$Res> implements $ParentStateCopyWith<T, $Res> {
  factory $SuccessCopyWith(Success<T> value, $Res Function(Success<T>) _then) = _$SuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessCopyWithImpl<T,$Res>
    implements $SuccessCopyWith<T, $Res> {
  _$SuccessCopyWithImpl(this._self, this._then);

  final Success<T> _self;
  final $Res Function(Success<T>) _then;

/// Create a copy of ParentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(Success<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class Error<T> implements ParentState<T> {
  const Error(this.message);
  

 final  String message;

/// Create a copy of ParentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<T, Error<T>> get copyWith => _$ErrorCopyWithImpl<T, Error<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ParentState<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<T,$Res> implements $ParentStateCopyWith<T, $Res> {
  factory $ErrorCopyWith(Error<T> value, $Res Function(Error<T>) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorCopyWithImpl<T,$Res>
    implements $ErrorCopyWith<T, $Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error<T> _self;
  final $Res Function(Error<T>) _then;

/// Create a copy of ParentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(Error<T>(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class Empty<T> implements ParentState<T> {
  const Empty();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Empty<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ParentState<$T>.empty()';
}


}




/// @nodoc


class DeleteAccount<T> implements ParentState<T> {
  const DeleteAccount(this.data);
  

 final  bool data;

/// Create a copy of ParentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteAccountCopyWith<T, DeleteAccount<T>> get copyWith => _$DeleteAccountCopyWithImpl<T, DeleteAccount<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteAccount<T>&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ParentState<$T>.deleteAccount(data: $data)';
}


}

/// @nodoc
abstract mixin class $DeleteAccountCopyWith<T,$Res> implements $ParentStateCopyWith<T, $Res> {
  factory $DeleteAccountCopyWith(DeleteAccount<T> value, $Res Function(DeleteAccount<T>) _then) = _$DeleteAccountCopyWithImpl;
@useResult
$Res call({
 bool data
});




}
/// @nodoc
class _$DeleteAccountCopyWithImpl<T,$Res>
    implements $DeleteAccountCopyWith<T, $Res> {
  _$DeleteAccountCopyWithImpl(this._self, this._then);

  final DeleteAccount<T> _self;
  final $Res Function(DeleteAccount<T>) _then;

/// Create a copy of ParentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(DeleteAccount<T>(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class Subscripe<T> implements ParentState<T> {
  const Subscripe(this.product);
  

 final  Plans product;

/// Create a copy of ParentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscripeCopyWith<T, Subscripe<T>> get copyWith => _$SubscripeCopyWithImpl<T, Subscripe<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Subscripe<T>&&(identical(other.product, product) || other.product == product));
}


@override
int get hashCode => Object.hash(runtimeType,product);

@override
String toString() {
  return 'ParentState<$T>.subscripe(product: $product)';
}


}

/// @nodoc
abstract mixin class $SubscripeCopyWith<T,$Res> implements $ParentStateCopyWith<T, $Res> {
  factory $SubscripeCopyWith(Subscripe<T> value, $Res Function(Subscripe<T>) _then) = _$SubscripeCopyWithImpl;
@useResult
$Res call({
 Plans product
});




}
/// @nodoc
class _$SubscripeCopyWithImpl<T,$Res>
    implements $SubscripeCopyWith<T, $Res> {
  _$SubscripeCopyWithImpl(this._self, this._then);

  final Subscripe<T> _self;
  final $Res Function(Subscripe<T>) _then;

/// Create a copy of ParentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,}) {
  return _then(Subscripe<T>(
null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Plans,
  ));
}


}

// dart format on
