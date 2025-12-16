import 'package:clean_architecture/features/driver/data/datasource/remote/driver_data_source.dart';
import 'package:clean_architecture/features/driver/domain/entities/driver_entity.dart';
import 'package:clean_architecture/features/driver/domain/mapper/driver_mapper.dart';
import 'package:clean_architecture/service/network/api_result.dart';

abstract class DriverRepository {
  Future<ApiResult<List<DriverEntity>>> getListDriver();
}

class DriverRepositoryImpl extends DriverRepository {
  final DriverDataSource dataSource;

  DriverRepositoryImpl(this.dataSource);
  
  @override
  Future<ApiResult<List<DriverEntity>>> getListDriver() async {
   final model = await dataSource.getListDriver();
    return model.when(
      success: (data) => ApiResult.success(data.map((e) => e.toEntity()).toList()),
      failure: (err) => ApiResult.failure(err),
    );
  }
}
