import 'package:dio/dio.dart';

import '../client_interceptors/guard_interceptor.dart';
import '../client_interceptors/logger_interceptor.dart';
import '../client_interceptors/sentry_interceptor.dart';
import '../constants/app_stage.dart';

class CustomClient {
  final String appStage;
  final String baseUrl;

  final Duration connectTimeout;
  final Duration receiveTimeout;

  final Map<String, dynamic>? headers;
  final void Function(RequestOptions options)? onRequest;
  final void Function(Response<dynamic> response)? onResponse;
  final void Function(DioException err)? onError;

  CustomClient({
    required this.appStage,
    required this.baseUrl,
    this.connectTimeout = const Duration(seconds: 60),
    this.receiveTimeout = const Duration(seconds: 60),
    this.headers,
    this.onRequest,
    this.onResponse,
    this.onError,
  });

  Dio get instance {
    final dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: connectTimeout,
      receiveTimeout: receiveTimeout,
      contentType: Headers.jsonContentType,
      headers: headers,
    ));

    if (appStage != AppStage.prod.name) {
      dio.interceptors.add(LoggerInterceptor());
    }

    dio.interceptors.addAll([
      GuardInterceptor(requestHandler: onRequest, responseHandler: onResponse, errorHandler: onError),
      SentryInterceptor(appStage: appStage),
    ]);

    return dio;
  }
}
