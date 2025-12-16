// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'driver.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Driver {

@JsonKey(name: 'meeting_key') int? get meetingKey;@JsonKey(name: 'session_key') int? get sessionKey;@JsonKey(name: 'driver_number') int? get driverNumber;@JsonKey(name: 'broadcast_name') String? get broadcastName;@JsonKey(name: 'full_name') String? get fullName;@JsonKey(name: 'name_acronym') String? get nameAcronym;@JsonKey(name: 'team_name') String? get teamName;@JsonKey(name: 'team_colour') String? get teamColour;@JsonKey(name: 'first_name') String? get firstName;@JsonKey(name: 'last_name') String? get lastName;@JsonKey(name: 'headshot_url') String? get headshotUrl;@JsonKey(name: 'country_code') String? get countryCode;
/// Create a copy of Driver
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DriverCopyWith<Driver> get copyWith => _$DriverCopyWithImpl<Driver>(this as Driver, _$identity);

  /// Serializes this Driver to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Driver&&(identical(other.meetingKey, meetingKey) || other.meetingKey == meetingKey)&&(identical(other.sessionKey, sessionKey) || other.sessionKey == sessionKey)&&(identical(other.driverNumber, driverNumber) || other.driverNumber == driverNumber)&&(identical(other.broadcastName, broadcastName) || other.broadcastName == broadcastName)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.nameAcronym, nameAcronym) || other.nameAcronym == nameAcronym)&&(identical(other.teamName, teamName) || other.teamName == teamName)&&(identical(other.teamColour, teamColour) || other.teamColour == teamColour)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.headshotUrl, headshotUrl) || other.headshotUrl == headshotUrl)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,meetingKey,sessionKey,driverNumber,broadcastName,fullName,nameAcronym,teamName,teamColour,firstName,lastName,headshotUrl,countryCode);

@override
String toString() {
  return 'Driver(meetingKey: $meetingKey, sessionKey: $sessionKey, driverNumber: $driverNumber, broadcastName: $broadcastName, fullName: $fullName, nameAcronym: $nameAcronym, teamName: $teamName, teamColour: $teamColour, firstName: $firstName, lastName: $lastName, headshotUrl: $headshotUrl, countryCode: $countryCode)';
}


}

/// @nodoc
abstract mixin class $DriverCopyWith<$Res>  {
  factory $DriverCopyWith(Driver value, $Res Function(Driver) _then) = _$DriverCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'meeting_key') int? meetingKey,@JsonKey(name: 'session_key') int? sessionKey,@JsonKey(name: 'driver_number') int? driverNumber,@JsonKey(name: 'broadcast_name') String? broadcastName,@JsonKey(name: 'full_name') String? fullName,@JsonKey(name: 'name_acronym') String? nameAcronym,@JsonKey(name: 'team_name') String? teamName,@JsonKey(name: 'team_colour') String? teamColour,@JsonKey(name: 'first_name') String? firstName,@JsonKey(name: 'last_name') String? lastName,@JsonKey(name: 'headshot_url') String? headshotUrl,@JsonKey(name: 'country_code') String? countryCode
});




}
/// @nodoc
class _$DriverCopyWithImpl<$Res>
    implements $DriverCopyWith<$Res> {
  _$DriverCopyWithImpl(this._self, this._then);

  final Driver _self;
  final $Res Function(Driver) _then;

/// Create a copy of Driver
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? meetingKey = freezed,Object? sessionKey = freezed,Object? driverNumber = freezed,Object? broadcastName = freezed,Object? fullName = freezed,Object? nameAcronym = freezed,Object? teamName = freezed,Object? teamColour = freezed,Object? firstName = freezed,Object? lastName = freezed,Object? headshotUrl = freezed,Object? countryCode = freezed,}) {
  return _then(_self.copyWith(
meetingKey: freezed == meetingKey ? _self.meetingKey : meetingKey // ignore: cast_nullable_to_non_nullable
as int?,sessionKey: freezed == sessionKey ? _self.sessionKey : sessionKey // ignore: cast_nullable_to_non_nullable
as int?,driverNumber: freezed == driverNumber ? _self.driverNumber : driverNumber // ignore: cast_nullable_to_non_nullable
as int?,broadcastName: freezed == broadcastName ? _self.broadcastName : broadcastName // ignore: cast_nullable_to_non_nullable
as String?,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,nameAcronym: freezed == nameAcronym ? _self.nameAcronym : nameAcronym // ignore: cast_nullable_to_non_nullable
as String?,teamName: freezed == teamName ? _self.teamName : teamName // ignore: cast_nullable_to_non_nullable
as String?,teamColour: freezed == teamColour ? _self.teamColour : teamColour // ignore: cast_nullable_to_non_nullable
as String?,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,headshotUrl: freezed == headshotUrl ? _self.headshotUrl : headshotUrl // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Driver].
extension DriverPatterns on Driver {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Driver value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Driver() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Driver value)  $default,){
final _that = this;
switch (_that) {
case _Driver():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Driver value)?  $default,){
final _that = this;
switch (_that) {
case _Driver() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'meeting_key')  int? meetingKey, @JsonKey(name: 'session_key')  int? sessionKey, @JsonKey(name: 'driver_number')  int? driverNumber, @JsonKey(name: 'broadcast_name')  String? broadcastName, @JsonKey(name: 'full_name')  String? fullName, @JsonKey(name: 'name_acronym')  String? nameAcronym, @JsonKey(name: 'team_name')  String? teamName, @JsonKey(name: 'team_colour')  String? teamColour, @JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName, @JsonKey(name: 'headshot_url')  String? headshotUrl, @JsonKey(name: 'country_code')  String? countryCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Driver() when $default != null:
return $default(_that.meetingKey,_that.sessionKey,_that.driverNumber,_that.broadcastName,_that.fullName,_that.nameAcronym,_that.teamName,_that.teamColour,_that.firstName,_that.lastName,_that.headshotUrl,_that.countryCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'meeting_key')  int? meetingKey, @JsonKey(name: 'session_key')  int? sessionKey, @JsonKey(name: 'driver_number')  int? driverNumber, @JsonKey(name: 'broadcast_name')  String? broadcastName, @JsonKey(name: 'full_name')  String? fullName, @JsonKey(name: 'name_acronym')  String? nameAcronym, @JsonKey(name: 'team_name')  String? teamName, @JsonKey(name: 'team_colour')  String? teamColour, @JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName, @JsonKey(name: 'headshot_url')  String? headshotUrl, @JsonKey(name: 'country_code')  String? countryCode)  $default,) {final _that = this;
switch (_that) {
case _Driver():
return $default(_that.meetingKey,_that.sessionKey,_that.driverNumber,_that.broadcastName,_that.fullName,_that.nameAcronym,_that.teamName,_that.teamColour,_that.firstName,_that.lastName,_that.headshotUrl,_that.countryCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'meeting_key')  int? meetingKey, @JsonKey(name: 'session_key')  int? sessionKey, @JsonKey(name: 'driver_number')  int? driverNumber, @JsonKey(name: 'broadcast_name')  String? broadcastName, @JsonKey(name: 'full_name')  String? fullName, @JsonKey(name: 'name_acronym')  String? nameAcronym, @JsonKey(name: 'team_name')  String? teamName, @JsonKey(name: 'team_colour')  String? teamColour, @JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName, @JsonKey(name: 'headshot_url')  String? headshotUrl, @JsonKey(name: 'country_code')  String? countryCode)?  $default,) {final _that = this;
switch (_that) {
case _Driver() when $default != null:
return $default(_that.meetingKey,_that.sessionKey,_that.driverNumber,_that.broadcastName,_that.fullName,_that.nameAcronym,_that.teamName,_that.teamColour,_that.firstName,_that.lastName,_that.headshotUrl,_that.countryCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Driver implements Driver {
  const _Driver({@JsonKey(name: 'meeting_key') this.meetingKey, @JsonKey(name: 'session_key') this.sessionKey, @JsonKey(name: 'driver_number') this.driverNumber, @JsonKey(name: 'broadcast_name') this.broadcastName, @JsonKey(name: 'full_name') this.fullName, @JsonKey(name: 'name_acronym') this.nameAcronym, @JsonKey(name: 'team_name') this.teamName, @JsonKey(name: 'team_colour') this.teamColour, @JsonKey(name: 'first_name') this.firstName, @JsonKey(name: 'last_name') this.lastName, @JsonKey(name: 'headshot_url') this.headshotUrl, @JsonKey(name: 'country_code') this.countryCode});
  factory _Driver.fromJson(Map<String, dynamic> json) => _$DriverFromJson(json);

@override@JsonKey(name: 'meeting_key') final  int? meetingKey;
@override@JsonKey(name: 'session_key') final  int? sessionKey;
@override@JsonKey(name: 'driver_number') final  int? driverNumber;
@override@JsonKey(name: 'broadcast_name') final  String? broadcastName;
@override@JsonKey(name: 'full_name') final  String? fullName;
@override@JsonKey(name: 'name_acronym') final  String? nameAcronym;
@override@JsonKey(name: 'team_name') final  String? teamName;
@override@JsonKey(name: 'team_colour') final  String? teamColour;
@override@JsonKey(name: 'first_name') final  String? firstName;
@override@JsonKey(name: 'last_name') final  String? lastName;
@override@JsonKey(name: 'headshot_url') final  String? headshotUrl;
@override@JsonKey(name: 'country_code') final  String? countryCode;

/// Create a copy of Driver
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DriverCopyWith<_Driver> get copyWith => __$DriverCopyWithImpl<_Driver>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DriverToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Driver&&(identical(other.meetingKey, meetingKey) || other.meetingKey == meetingKey)&&(identical(other.sessionKey, sessionKey) || other.sessionKey == sessionKey)&&(identical(other.driverNumber, driverNumber) || other.driverNumber == driverNumber)&&(identical(other.broadcastName, broadcastName) || other.broadcastName == broadcastName)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.nameAcronym, nameAcronym) || other.nameAcronym == nameAcronym)&&(identical(other.teamName, teamName) || other.teamName == teamName)&&(identical(other.teamColour, teamColour) || other.teamColour == teamColour)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.headshotUrl, headshotUrl) || other.headshotUrl == headshotUrl)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,meetingKey,sessionKey,driverNumber,broadcastName,fullName,nameAcronym,teamName,teamColour,firstName,lastName,headshotUrl,countryCode);

@override
String toString() {
  return 'Driver(meetingKey: $meetingKey, sessionKey: $sessionKey, driverNumber: $driverNumber, broadcastName: $broadcastName, fullName: $fullName, nameAcronym: $nameAcronym, teamName: $teamName, teamColour: $teamColour, firstName: $firstName, lastName: $lastName, headshotUrl: $headshotUrl, countryCode: $countryCode)';
}


}

/// @nodoc
abstract mixin class _$DriverCopyWith<$Res> implements $DriverCopyWith<$Res> {
  factory _$DriverCopyWith(_Driver value, $Res Function(_Driver) _then) = __$DriverCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'meeting_key') int? meetingKey,@JsonKey(name: 'session_key') int? sessionKey,@JsonKey(name: 'driver_number') int? driverNumber,@JsonKey(name: 'broadcast_name') String? broadcastName,@JsonKey(name: 'full_name') String? fullName,@JsonKey(name: 'name_acronym') String? nameAcronym,@JsonKey(name: 'team_name') String? teamName,@JsonKey(name: 'team_colour') String? teamColour,@JsonKey(name: 'first_name') String? firstName,@JsonKey(name: 'last_name') String? lastName,@JsonKey(name: 'headshot_url') String? headshotUrl,@JsonKey(name: 'country_code') String? countryCode
});




}
/// @nodoc
class __$DriverCopyWithImpl<$Res>
    implements _$DriverCopyWith<$Res> {
  __$DriverCopyWithImpl(this._self, this._then);

  final _Driver _self;
  final $Res Function(_Driver) _then;

/// Create a copy of Driver
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? meetingKey = freezed,Object? sessionKey = freezed,Object? driverNumber = freezed,Object? broadcastName = freezed,Object? fullName = freezed,Object? nameAcronym = freezed,Object? teamName = freezed,Object? teamColour = freezed,Object? firstName = freezed,Object? lastName = freezed,Object? headshotUrl = freezed,Object? countryCode = freezed,}) {
  return _then(_Driver(
meetingKey: freezed == meetingKey ? _self.meetingKey : meetingKey // ignore: cast_nullable_to_non_nullable
as int?,sessionKey: freezed == sessionKey ? _self.sessionKey : sessionKey // ignore: cast_nullable_to_non_nullable
as int?,driverNumber: freezed == driverNumber ? _self.driverNumber : driverNumber // ignore: cast_nullable_to_non_nullable
as int?,broadcastName: freezed == broadcastName ? _self.broadcastName : broadcastName // ignore: cast_nullable_to_non_nullable
as String?,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,nameAcronym: freezed == nameAcronym ? _self.nameAcronym : nameAcronym // ignore: cast_nullable_to_non_nullable
as String?,teamName: freezed == teamName ? _self.teamName : teamName // ignore: cast_nullable_to_non_nullable
as String?,teamColour: freezed == teamColour ? _self.teamColour : teamColour // ignore: cast_nullable_to_non_nullable
as String?,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,headshotUrl: freezed == headshotUrl ? _self.headshotUrl : headshotUrl // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
