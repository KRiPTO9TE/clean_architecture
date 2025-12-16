import 'package:freezed_annotation/freezed_annotation.dart';

part 'driver.freezed.dart';
part 'driver.g.dart';

@freezed
abstract class Driver with _$Driver {
  const factory Driver({
    @JsonKey(name: 'meeting_key') int? meetingKey,
    @JsonKey(name: 'session_key') int? sessionKey,
    @JsonKey(name: 'driver_number') int? driverNumber,
    @JsonKey(name: 'broadcast_name') String? broadcastName,
    @JsonKey(name: 'full_name') String? fullName,
    @JsonKey(name: 'name_acronym') String? nameAcronym,
    @JsonKey(name: 'team_name') String? teamName,
    @JsonKey(name: 'team_colour') String? teamColour,
    @JsonKey(name: 'first_name') String? firstName,
    @JsonKey(name: 'last_name') String? lastName,
    @JsonKey(name: 'headshot_url') String? headshotUrl,
    @JsonKey(name: 'country_code') String? countryCode,
  }) = _Driver;

  factory Driver.fromJson(Map<String, dynamic> json) =>
      _$DriverFromJson(json);
}