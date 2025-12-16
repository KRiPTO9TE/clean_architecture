import 'package:clean_architecture/core/usecase/usecase.dart';
import 'package:clean_architecture/features/driver/domain/entities/driver_entity.dart';
import 'package:clean_architecture/features/driver/domain/repository/driver_repository.dart';
import 'package:clean_architecture/service/network/api_result.dart';

class GetListDriverUsecase
    implements UseCaseNoParams<ApiResult<List<DriverEntity>>> {
  final DriverRepository repository;

  GetListDriverUsecase(this.repository);
  
  @override
  Future<ApiResult<List<DriverEntity>>> call() async {
    return await repository.getListDriver();
  }
}
