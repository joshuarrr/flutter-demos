// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hello_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HelloState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HelloState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HelloState()';
}


}

/// @nodoc
class $HelloStateCopyWith<$Res>  {
$HelloStateCopyWith(HelloState _, $Res Function(HelloState) __);
}


/// Adds pattern-matching-related methods to [HelloState].
extension HelloStatePatterns on HelloState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HelloInitial value)?  initial,TResult Function( HelloLoading value)?  loading,TResult Function( HelloSuccess value)?  success,TResult Function( HelloError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HelloInitial() when initial != null:
return initial(_that);case HelloLoading() when loading != null:
return loading(_that);case HelloSuccess() when success != null:
return success(_that);case HelloError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HelloInitial value)  initial,required TResult Function( HelloLoading value)  loading,required TResult Function( HelloSuccess value)  success,required TResult Function( HelloError value)  error,}){
final _that = this;
switch (_that) {
case HelloInitial():
return initial(_that);case HelloLoading():
return loading(_that);case HelloSuccess():
return success(_that);case HelloError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HelloInitial value)?  initial,TResult? Function( HelloLoading value)?  loading,TResult? Function( HelloSuccess value)?  success,TResult? Function( HelloError value)?  error,}){
final _that = this;
switch (_that) {
case HelloInitial() when initial != null:
return initial(_that);case HelloLoading() when loading != null:
return loading(_that);case HelloSuccess() when success != null:
return success(_that);case HelloError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( HelloMessage message)?  success,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HelloInitial() when initial != null:
return initial();case HelloLoading() when loading != null:
return loading();case HelloSuccess() when success != null:
return success(_that.message);case HelloError() when error != null:
return error(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( HelloMessage message)  success,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case HelloInitial():
return initial();case HelloLoading():
return loading();case HelloSuccess():
return success(_that.message);case HelloError():
return error(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( HelloMessage message)?  success,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case HelloInitial() when initial != null:
return initial();case HelloLoading() when loading != null:
return loading();case HelloSuccess() when success != null:
return success(_that.message);case HelloError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class HelloInitial implements HelloState {
  const HelloInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HelloInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HelloState.initial()';
}


}




/// @nodoc


class HelloLoading implements HelloState {
  const HelloLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HelloLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HelloState.loading()';
}


}




/// @nodoc


class HelloSuccess implements HelloState {
  const HelloSuccess(this.message);
  

 final  HelloMessage message;

/// Create a copy of HelloState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HelloSuccessCopyWith<HelloSuccess> get copyWith => _$HelloSuccessCopyWithImpl<HelloSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HelloSuccess&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'HelloState.success(message: $message)';
}


}

/// @nodoc
abstract mixin class $HelloSuccessCopyWith<$Res> implements $HelloStateCopyWith<$Res> {
  factory $HelloSuccessCopyWith(HelloSuccess value, $Res Function(HelloSuccess) _then) = _$HelloSuccessCopyWithImpl;
@useResult
$Res call({
 HelloMessage message
});




}
/// @nodoc
class _$HelloSuccessCopyWithImpl<$Res>
    implements $HelloSuccessCopyWith<$Res> {
  _$HelloSuccessCopyWithImpl(this._self, this._then);

  final HelloSuccess _self;
  final $Res Function(HelloSuccess) _then;

/// Create a copy of HelloState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(HelloSuccess(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as HelloMessage,
  ));
}


}

/// @nodoc


class HelloError implements HelloState {
  const HelloError(this.failure);
  

 final  Failure failure;

/// Create a copy of HelloState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HelloErrorCopyWith<HelloError> get copyWith => _$HelloErrorCopyWithImpl<HelloError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HelloError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'HelloState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $HelloErrorCopyWith<$Res> implements $HelloStateCopyWith<$Res> {
  factory $HelloErrorCopyWith(HelloError value, $Res Function(HelloError) _then) = _$HelloErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$HelloErrorCopyWithImpl<$Res>
    implements $HelloErrorCopyWith<$Res> {
  _$HelloErrorCopyWithImpl(this._self, this._then);

  final HelloError _self;
  final $Res Function(HelloError) _then;

/// Create a copy of HelloState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(HelloError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
