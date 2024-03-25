import 'dart:async';

import 'package:dio/dio.dart';

import '../constants/app_stage.dart';
import '../errors/api_error.dart';
import 'logger_interceptor.dart';
import 'sentry_interceptor.dart';

class APIInterceptor extends InterceptorsWrapper {
  final String baseUrl;
  final String appStage;
  final String resignTokenEndpoint;
  final void Function(Object err) onResignTokenError;
  final FutureOr<String> Function() getCurrentAccessToken;
  final FutureOr<String> Function() getCurrentRefreshToken;
  final void Function(String accessToken, String refreshToken) onTokenResigned;

  final Map<String, dynamic>? headers;
  final FutureOr<RequestOptions> Function(RequestOptions options)? onAccessTokenExpired;
  final FutureOr<RequestOptions> Function(RequestOptions options)? onPermissionNotAllowed;

  APIInterceptor({
    required this.baseUrl,
    required this.appStage,
    required this.resignTokenEndpoint,
    required this.getCurrentAccessToken,
    required this.getCurrentRefreshToken,
    required this.onResignTokenError,
    required this.onTokenResigned,
    this.headers,
    this.onAccessTokenExpired,
    this.onPermissionNotAllowed,
  });

  /// Auto add `Authorization` in header.
  ///
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    options.headers['Authorization'] = 'Bearer ${await getCurrentAccessToken()}';

    if (headers != null) {
      options.headers.addAll(headers!);
    }

    return handler.next(options);
  }

  /// Detect error type to automatically re-authorized token and retry or return custom error.
  ///
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final statusCode = err.response?.statusCode ?? 0;
    final responseError = err.response?.data['error'] ?? '';

    if (err.type == DioExceptionType.cancel) return handler.resolve(Response(requestOptions: err.requestOptions, statusCode: 204));

    if (statusCode == 400) return handler.reject(APIBadRequest(err.requestOptions, err.response));

    if (statusCode == 401 && responseError == 'Access Token is Expired') {
      try {
        if (onAccessTokenExpired != null) {
          final response = await _retryRequest(requestOptions: await onAccessTokenExpired!(err.requestOptions));
          return handler.resolve(response);
        }

        err.requestOptions.headers['Authorization'] = 'Bearer ${await _resignAccessToken(onTokenResigned)}';
        final response = await _retryRequest(requestOptions: err.requestOptions);
        return handler.resolve(response);
      } catch (e) {
        onResignTokenError(e);
        return handler.reject(APIUnauthorized(err.requestOptions, err.response));
      }
    }

    if (statusCode == 401) {
      return handler.reject(APIUnauthorized(err.requestOptions, err.response));
    }

    if (statusCode == 403 && responseError == '...') {
      try {
        if (onPermissionNotAllowed != null) {
          final response = await _retryRequest(requestOptions: await onPermissionNotAllowed!(err.requestOptions));
          return handler.resolve(response);
        }

        err.requestOptions.headers['Authorization'] = 'Bearer ${await _resignAccessToken(onTokenResigned)}';
        final response = await _retryRequest(requestOptions: err.requestOptions);
        return handler.resolve(response);
      } catch (e) {
        onResignTokenError(e);
        return handler.reject(APIForbidden(err.requestOptions, err.response));
      }
    }

    if (statusCode == 404) return handler.reject(APINotFound(err.requestOptions, err.response));

    if (statusCode == 409) return handler.reject(APIConflict(err.requestOptions, err.response));

    if (statusCode >= 500) return handler.reject(APIError(err.requestOptions, err.response));

    return handler.reject(err);
  }

  /// Create new [Dio] and resign access token then save it to secure storage.
  ///
  Future<String> _resignAccessToken(Function(String accessToken, String refreshToken) onTokenResigned) async {
    final dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      contentType: Headers.jsonContentType,
    ));

    if (appStage == AppStage.dev.name) dio.interceptors.add(LoggerInterceptor());
    dio.interceptors.add(SentryInterceptor(appStage: appStage));

    dio.options.headers['Authorization'] = 'Bearer ${await getCurrentRefreshToken()}';
    if (headers != null) dio.options.headers.addAll(headers!);

    final response = await dio.post(resignTokenEndpoint);

    if (response.statusCode == 204) return '';

    onTokenResigned(
      response.data['token'],
      response.data['refresh_token'],
    );

    return response.data['token'];
  }

  /// Create new [Dio] and retry the request with provided [RequestOptions].
  ///
  Future<Response<dynamic>> _retryRequest({required RequestOptions requestOptions}) async {
    final dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      contentType: Headers.jsonContentType,
    ));

    if (appStage == AppStage.dev.name) dio.interceptors.add(LoggerInterceptor());
    dio.interceptors.add(SentryInterceptor(appStage: appStage));

    return dio.request(
      requestOptions.path,
      options: Options(
        method: requestOptions.method,
        headers: requestOptions.headers,
      ),
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
    );
  }
}
