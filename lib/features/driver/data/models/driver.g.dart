// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'driver.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Driver _$DriverFromJson(Map<String, dynamic> json) => _Driver(
  meetingKey: (json['meeting_key'] as num?)?.toInt(),
  sessionKey: (json['session_key'] as num?)?.toInt(),
  driverNumber: (json['driver_number'] as num?)?.toInt(),
  broadcastName: json['broadcast_name'] as String?,
  fullName: json['full_name'] as String?,
  nameAcronym: json['name_acronym'] as String?,
  teamName: json['team_name'] as String?,
  teamColour: json['team_colour'] as String?,
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  headshotUrl: json['headshot_url'] as String?,
  countryCode: json['country_code'] as String?,
);

Map<String, dynamic> _$DriverToJson(_Driver instance) => <String, dynamic>{
  'meeting_key': instance.meetingKey,
  'session_key': instance.sessionKey,
  'driver_number': instance.driverNumber,
  'broadcast_name': instance.broadcastName,
  'full_name': instance.fullName,
  'name_acronym': instance.nameAcronym,
  'team_name': instance.teamName,
  'team_colour': instance.teamColour,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'headshot_url': instance.headshotUrl,
  'country_code': instance.countryCode,
};
