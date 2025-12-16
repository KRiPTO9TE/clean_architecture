// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_driver_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ListDriverState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListDriverState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ListDriverState()';
}


}

/// @nodoc
class $ListDriverStateCopyWith<$Res>  {
$ListDriverStateCopyWith(ListDriverState _, $Res Function(ListDriverState) __);
}


/// Adds pattern-matching-related methods to [ListDriverState].
extension ListDriverStatePatterns on ListDriverState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ListDriverInitial value)?  initial,TResult Function( ListDriverLoading value)?  loading,TResult Function( ListDriverLoaded value)?  loaded,TResult Function( ListDriverError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ListDriverInitial() when initial != null:
return initial(_that);case ListDriverLoading() when loading != null:
return loading(_that);case ListDriverLoaded() when loaded != null:
return loaded(_that);case ListDriverError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ListDriverInitial value)  initial,required TResult Function( ListDriverLoading value)  loading,required TResult Function( ListDriverLoaded value)  loaded,required TResult Function( ListDriverError value)  error,}){
final _that = this;
switch (_that) {
case ListDriverInitial():
return initial(_that);case ListDriverLoading():
return loading(_that);case ListDriverLoaded():
return loaded(_that);case ListDriverError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ListDriverInitial value)?  initial,TResult? Function( ListDriverLoading value)?  loading,TResult? Function( ListDriverLoaded value)?  loaded,TResult? Function( ListDriverError value)?  error,}){
final _that = this;
switch (_that) {
case ListDriverInitial() when initial != null:
return initial(_that);case ListDriverLoading() when loading != null:
return loading(_that);case ListDriverLoaded() when loaded != null:
return loaded(_that);case ListDriverError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<DriverEntity> data)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ListDriverInitial() when initial != null:
return initial();case ListDriverLoading() when loading != null:
return loading();case ListDriverLoaded() when loaded != null:
return loaded(_that.data);case ListDriverError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<DriverEntity> data)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case ListDriverInitial():
return initial();case ListDriverLoading():
return loading();case ListDriverLoaded():
return loaded(_that.data);case ListDriverError():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<DriverEntity> data)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case ListDriverInitial() when initial != null:
return initial();case ListDriverLoading() when loading != null:
return loading();case ListDriverLoaded() when loaded != null:
return loaded(_that.data);case ListDriverError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class ListDriverInitial implements ListDriverState {
  const ListDriverInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListDriverInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ListDriverState.initial()';
}


}




/// @nodoc


class ListDriverLoading implements ListDriverState {
  const ListDriverLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListDriverLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ListDriverState.loading()';
}


}




/// @nodoc


class ListDriverLoaded implements ListDriverState {
  const ListDriverLoaded({required final  List<DriverEntity> data}): _data = data;
  

 final  List<DriverEntity> _data;
 List<DriverEntity> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of ListDriverState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListDriverLoadedCopyWith<ListDriverLoaded> get copyWith => _$ListDriverLoadedCopyWithImpl<ListDriverLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListDriverLoaded&&const DeepCollectionEquality().equals(other._data, _data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'ListDriverState.loaded(data: $data)';
}


}

/// @nodoc
abstract mixin class $ListDriverLoadedCopyWith<$Res> implements $ListDriverStateCopyWith<$Res> {
  factory $ListDriverLoadedCopyWith(ListDriverLoaded value, $Res Function(ListDriverLoaded) _then) = _$ListDriverLoadedCopyWithImpl;
@useResult
$Res call({
 List<DriverEntity> data
});




}
/// @nodoc
class _$ListDriverLoadedCopyWithImpl<$Res>
    implements $ListDriverLoadedCopyWith<$Res> {
  _$ListDriverLoadedCopyWithImpl(this._self, this._then);

  final ListDriverLoaded _self;
  final $Res Function(ListDriverLoaded) _then;

/// Create a copy of ListDriverState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(ListDriverLoaded(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<DriverEntity>,
  ));
}


}

/// @nodoc


class ListDriverError implements ListDriverState {
  const ListDriverError(this.message);
  

 final  String message;

/// Create a copy of ListDriverState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListDriverErrorCopyWith<ListDriverError> get copyWith => _$ListDriverErrorCopyWithImpl<ListDriverError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListDriverError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ListDriverState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ListDriverErrorCopyWith<$Res> implements $ListDriverStateCopyWith<$Res> {
  factory $ListDriverErrorCopyWith(ListDriverError value, $Res Function(ListDriverError) _then) = _$ListDriverErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ListDriverErrorCopyWithImpl<$Res>
    implements $ListDriverErrorCopyWith<$Res> {
  _$ListDriverErrorCopyWithImpl(this._self, this._then);

  final ListDriverError _self;
  final $Res Function(ListDriverError) _then;

/// Create a copy of ListDriverState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ListDriverError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
