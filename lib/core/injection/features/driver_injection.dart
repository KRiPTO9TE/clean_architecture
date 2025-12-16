import 'dart:io';

import 'package:clean_architecture/core/injection/depedency_injection.dart';
import 'package:clean_architecture/features/driver/application/list_driver_bloc/list_driver_bloc.dart';
import 'package:clean_architecture/features/driver/data/datasource/remote/driver_data_source.dart';
import 'package:clean_architecture/features/driver/domain/repository/driver_repository.dart';
import 'package:clean_architecture/features/driver/domain/usecase/get_list_driver_usecase.dart';
import 'package:clean_architecture/service/network/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';

class DriverInjection {
  static void initBloc() {
    getIt.registerFactory<ListDriverBloc>(() => ListDriverBloc(getIt()));
  }

  static void initRepository() {
    getIt.registerLazySingleton<DriverRepository>(
      () => DriverRepositoryImpl(getIt()),
    );
  }

  static void initUseCase() {
    getIt.registerLazySingleton<GetListDriverUsecase>(
      () => GetListDriverUsecase(getIt()),
    );
  }

  static void initRemoteDataSource() {
    getIt.registerLazySingleton<DriverDataSource>(
      () => DriverDataSourceImpl(
        getIt<DioClient>(instanceName: 'MainApiClient'),
      ),
    );
  }

  static void _initBaseUrl() {
    if (!getIt.isRegistered<String>(instanceName: 'BaseUrl')) {
      getIt.registerSingleton<String>(
        'https://api.openf1.org',
        instanceName: 'BaseUrl',
      );
    }
  }

  static void initDio() {
    _initBaseUrl();
    final dio = Dio();
    if (!getIt.isRegistered<DioClient>(instanceName: 'MainApiClient')) {
      getIt.registerLazySingleton<DioClient>(
        () => DioClient(
          baseUrl: getIt<String>(instanceName: 'BaseUrl'),
          version: 'v1',
          dio: dio,
          interceptors: [RetryInterceptor(dio: dio, retries: 1)],
          httpClient: HttpClient(),
        ),
        instanceName: 'MainApiClient',
      );
    }
  }

  static void init() {
    initDio();
    initRemoteDataSource();
    initUseCase();
    initRepository();
    initBloc();
  }
}
