import 'package:dio/dio.dart';
import 'package:news_c15_str/core/auth_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';

class ApiManager {
  late Dio dio;

  ApiManager() {
    dio = Dio(BaseOptions(baseUrl: "https://newsapi.org"))
    ..interceptors.add(AuthInterceptor())
      ..interceptors.add(
        TalkerDioLogger(
          settings: const TalkerDioLoggerSettings(
            printResponseData: true,
            printRequestData: true,
            printRequestHeaders: true
          ),
        ),
      );
  }

  Future<Response> getApi(String endPoint, {Map<String, dynamic>? params}) {
    return dio.get(endPoint, queryParameters: params);
  }

  Future<Response> postApi(String endPoint, {Map<String, dynamic>? body}) {
    return dio.post(endPoint, data: body);
  }
}
