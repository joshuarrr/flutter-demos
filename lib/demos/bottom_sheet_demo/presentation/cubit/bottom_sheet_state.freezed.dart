// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bottom_sheet_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BottomSheetState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BottomSheetState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BottomSheetState()';
}


}

/// @nodoc
class $BottomSheetStateCopyWith<$Res>  {
$BottomSheetStateCopyWith(BottomSheetState _, $Res Function(BottomSheetState) __);
}


/// Adds pattern-matching-related methods to [BottomSheetState].
extension BottomSheetStatePatterns on BottomSheetState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BottomSheetInitial value)?  initial,TResult Function( BottomSheetLoading value)?  loading,TResult Function( BottomSheetLoaded value)?  loaded,TResult Function( BottomSheetError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BottomSheetInitial() when initial != null:
return initial(_that);case BottomSheetLoading() when loading != null:
return loading(_that);case BottomSheetLoaded() when loaded != null:
return loaded(_that);case BottomSheetError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BottomSheetInitial value)  initial,required TResult Function( BottomSheetLoading value)  loading,required TResult Function( BottomSheetLoaded value)  loaded,required TResult Function( BottomSheetError value)  error,}){
final _that = this;
switch (_that) {
case BottomSheetInitial():
return initial(_that);case BottomSheetLoading():
return loading(_that);case BottomSheetLoaded():
return loaded(_that);case BottomSheetError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BottomSheetInitial value)?  initial,TResult? Function( BottomSheetLoading value)?  loading,TResult? Function( BottomSheetLoaded value)?  loaded,TResult? Function( BottomSheetError value)?  error,}){
final _that = this;
switch (_that) {
case BottomSheetInitial() when initial != null:
return initial(_that);case BottomSheetLoading() when loading != null:
return loading(_that);case BottomSheetLoaded() when loaded != null:
return loaded(_that);case BottomSheetError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<BottomSheetItem> items)?  loaded,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BottomSheetInitial() when initial != null:
return initial();case BottomSheetLoading() when loading != null:
return loading();case BottomSheetLoaded() when loaded != null:
return loaded(_that.items);case BottomSheetError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<BottomSheetItem> items)  loaded,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case BottomSheetInitial():
return initial();case BottomSheetLoading():
return loading();case BottomSheetLoaded():
return loaded(_that.items);case BottomSheetError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<BottomSheetItem> items)?  loaded,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case BottomSheetInitial() when initial != null:
return initial();case BottomSheetLoading() when loading != null:
return loading();case BottomSheetLoaded() when loaded != null:
return loaded(_that.items);case BottomSheetError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class BottomSheetInitial implements BottomSheetState {
  const BottomSheetInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BottomSheetInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BottomSheetState.initial()';
}


}




/// @nodoc


class BottomSheetLoading implements BottomSheetState {
  const BottomSheetLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BottomSheetLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BottomSheetState.loading()';
}


}




/// @nodoc


class BottomSheetLoaded implements BottomSheetState {
  const BottomSheetLoaded(final  List<BottomSheetItem> items): _items = items;
  

 final  List<BottomSheetItem> _items;
 List<BottomSheetItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of BottomSheetState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BottomSheetLoadedCopyWith<BottomSheetLoaded> get copyWith => _$BottomSheetLoadedCopyWithImpl<BottomSheetLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BottomSheetLoaded&&const DeepCollectionEquality().equals(other._items, _items));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'BottomSheetState.loaded(items: $items)';
}


}

/// @nodoc
abstract mixin class $BottomSheetLoadedCopyWith<$Res> implements $BottomSheetStateCopyWith<$Res> {
  factory $BottomSheetLoadedCopyWith(BottomSheetLoaded value, $Res Function(BottomSheetLoaded) _then) = _$BottomSheetLoadedCopyWithImpl;
@useResult
$Res call({
 List<BottomSheetItem> items
});




}
/// @nodoc
class _$BottomSheetLoadedCopyWithImpl<$Res>
    implements $BottomSheetLoadedCopyWith<$Res> {
  _$BottomSheetLoadedCopyWithImpl(this._self, this._then);

  final BottomSheetLoaded _self;
  final $Res Function(BottomSheetLoaded) _then;

/// Create a copy of BottomSheetState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(BottomSheetLoaded(
null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<BottomSheetItem>,
  ));
}


}

/// @nodoc


class BottomSheetError implements BottomSheetState {
  const BottomSheetError(this.failure);
  

 final  Failure failure;

/// Create a copy of BottomSheetState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BottomSheetErrorCopyWith<BottomSheetError> get copyWith => _$BottomSheetErrorCopyWithImpl<BottomSheetError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BottomSheetError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'BottomSheetState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $BottomSheetErrorCopyWith<$Res> implements $BottomSheetStateCopyWith<$Res> {
  factory $BottomSheetErrorCopyWith(BottomSheetError value, $Res Function(BottomSheetError) _then) = _$BottomSheetErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$BottomSheetErrorCopyWithImpl<$Res>
    implements $BottomSheetErrorCopyWith<$Res> {
  _$BottomSheetErrorCopyWithImpl(this._self, this._then);

  final BottomSheetError _self;
  final $Res Function(BottomSheetError) _then;

/// Create a copy of BottomSheetState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(BottomSheetError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
