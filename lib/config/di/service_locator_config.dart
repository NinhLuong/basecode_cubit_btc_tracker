import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:sample_btc_tracker/config/di/service_locator.dart';
import 'package:sample_btc_tracker/config/secret/api/endpoints.dart';
import 'package:sample_btc_tracker/config/di/service_locator_config.config.dart';
import 'package:sample_btc_tracker/core/data/datasources/remote/api/dio_interceptors/dio_log_interceptor.dart';
import 'package:sample_btc_tracker/core/data/datasources/remote/api/http_client/http_client.dart';

@InjectableInit(
  initializerName: 'initGetIt',
  asExtension: false,
  ignoreUnregisteredTypes: [HttpClient],
)
Future<void> configureDependencies() async {
  GetIt.instance
    ..registerSingleton<Dio>(
      Dio(
        BaseOptions(
          baseUrl: Endpoints.httpsApi.toString(),
          connectTimeout: const Duration(seconds: 15),
          contentType: Headers.jsonContentType,
          receiveDataWhenStatusError: true,
        ),
      ),
    )
    ..registerLazySingleton<HttpClient>(() {
      final dio = ServiceLocator.resolve<Dio>();
      dio.interceptors.addAll([DioLogInterceptor()]);
      return HttpClient(dio);
    });
  initGetIt(GetIt.instance);
}
