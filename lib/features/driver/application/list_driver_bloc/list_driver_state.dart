import 'package:clean_architecture/features/driver/domain/entities/driver_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_driver_state.freezed.dart';

@freezed
class ListDriverState with _$ListDriverState {
  const factory ListDriverState.initial() = ListDriverInitial;
  const factory ListDriverState.loading() = ListDriverLoading;
  const factory ListDriverState.loaded({required List<DriverEntity> data}) =
      ListDriverLoaded;
  const factory ListDriverState.error(String message) = ListDriverError;
}
