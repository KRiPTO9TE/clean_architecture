import 'package:clean_architecture/core/injection/features/driver_injection.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

class DependencyInjection {
  static init() {
    DriverInjection.init();
  }
}