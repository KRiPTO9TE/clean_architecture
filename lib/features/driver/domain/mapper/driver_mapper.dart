import 'package:clean_architecture/features/driver/data/models/driver.dart';
import 'package:clean_architecture/features/driver/domain/entities/driver_entity.dart';

extension DriverDto on Driver {
  DriverEntity toEntity() {
    return DriverEntity(
      meetingKey: meetingKey ?? 0,
      sessionKey: sessionKey ?? 0,
      driverNumber: driverNumber ?? 0,
      broadcastName: broadcastName ?? "",
      fullName: fullName ?? "",
      nameAcronym: nameAcronym ?? "",
      teamName: teamName ?? "",
      teamColour: teamColour ?? "",
      firstName: firstName ?? "",
      lastName: lastName ?? "",
      headshotUrl: headshotUrl ?? "",
      countryCode: countryCode ?? "",
    );
  }
}
