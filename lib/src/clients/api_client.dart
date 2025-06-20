import 'dart:async';

import 'package:chuck_interceptor/chuck_interceptor.dart';
import 'package:dio/dio.dart';

import '../client_interceptors/api_interceptor.dart';
import '../client_interceptors/guard_interceptor.dart';
import '../client_interceptors/logger_interceptor.dart';
import '../client_interceptors/sentry_interceptor.dart';
import '../constants/app_stage.dart';

class APIClient {
  final String baseUrl;
  final String appStage;
  final Chuck? chuckInterceptor;
  final String resignTokenEndpoint;
  final void Function(Object err) onResignTokenError;
  final FutureOr<String> Function() getCurrentAccessToken;
  final FutureOr<String> Function() getCurrentRefreshToken;
  final void Function(String accessToken, String refreshToken) onTokenResigned;

  final Duration connectTimeout;
  final Duration receiveTimeout;

  final Map<String, dynamic>? headers;
  final void Function(RequestOptions options)? onRequest;
  final void Function(Response<dynamic> response)? onResponse;
  final void Function(DioException err)? onError;
  final FutureOr<RequestOptions> Function(RequestOptions options)? onAccessTokenExpired;
  final FutureOr<RequestOptions> Function(RequestOptions options)? onPermissionNotAllowed;

  APIClient({
    required this.baseUrl,
    required this.appStage,
    this.chuckInterceptor,
    required this.resignTokenEndpoint,
    required this.onResignTokenError,
    required this.getCurrentAccessToken,
    required this.getCurrentRefreshToken,
    required this.onTokenResigned,
    this.connectTimeout = const Duration(seconds: 60),
    this.receiveTimeout = const Duration(seconds: 60),
    this.headers,
    this.onRequest,
    this.onResponse,
    this.onError,
    this.onAccessTokenExpired,
    this.onPermissionNotAllowed,
  });

  Dio get instance {
    final dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: connectTimeout,
      receiveTimeout: receiveTimeout,
      contentType: Headers.jsonContentType,
      headers: headers,
    ));

    if (chuckInterceptor != null) {
      dio.interceptors.add(chuckInterceptor!.dioInterceptor);
    }

    if (appStage != AppStage.prod.name) {
      dio.interceptors.add(LoggerInterceptor());
    }

    dio.interceptors.addAll([
      GuardInterceptor(requestHandler: onRequest, responseHandler: onResponse, errorHandler: onError),
      SentryInterceptor(appStage: appStage),
      APIInterceptor(
        baseUrl: baseUrl,
        appStage: appStage,
        getCurrentAccessToken: getCurrentAccessToken,
        getCurrentRefreshToken: getCurrentRefreshToken,
        onTokenResigned: onTokenResigned,
        resignTokenEndpoint: resignTokenEndpoint,
        onResignTokenError: onResignTokenError,
        onAccessTokenExpired: onAccessTokenExpired,
        onPermissionNotAllowed: onPermissionNotAllowed,
      ),
    ]);

    return dio;
  }
}
