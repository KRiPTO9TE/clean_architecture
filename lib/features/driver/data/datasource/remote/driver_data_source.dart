import 'package:clean_architecture/features/driver/data/models/driver.dart';
import 'package:clean_architecture/service/network/api_result.dart';
import 'package:clean_architecture/service/network/dio_client.dart';
import 'package:clean_architecture/service/network/network_exceptions.dart';

abstract class DriverDataSource {
  Future<ApiResult<List<Driver>>> getListDriver();
}

class DriverDataSourceImpl extends DriverDataSource{
  final DioClient dioClient;

  DriverDataSourceImpl(this.dioClient);
  
  @override
  Future<ApiResult<List<Driver>>> getListDriver() async{
    try {
      final List<dynamic> response = await dioClient.get<List<dynamic>>(
        'drivers?session_key=9159',
      ) ?? [];
      final datas = response
          .map((e) => Driver.fromJson(e as Map<String, dynamic>))
          .toList();
      return ApiResult.success(datas);
    } catch (e, stacktrace) {
      return ApiResult.failure(
        NetworkExceptions.getDioException(e, stacktrace),
      );
    }
  }
  
}