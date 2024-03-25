import 'dart:convert';

import '../../innovasive_flutter_utility.dart';

class SentryInterceptor extends InterceptorsWrapper {
  final String appStage;

  SentryInterceptor({
    required this.appStage,
  });

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    Sentry.addBreadcrumb(
      Breadcrumb(
        type: 'http',
        category: 'http',
        data: {
          'url': options.uri,
          'method': options.method,
          'body': appStage != AppStage.prod.name ? _bodyFrom(options) : null,
          'query_parameters': options.queryParameters.isNotEmpty ? options.queryParameters : null,
        },
      ),
    );

    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (appStage != AppStage.prod.name) {
      if (response.requestOptions.data != null) {
        Sentry.addBreadcrumb(
          Breadcrumb(
            type: 'http',
            category: 'http',
            data: {
              'url': response.requestOptions.uri,
              'method': response.requestOptions.method,
              'status_code': response.statusCode ?? 'NA',
              'response': response.data != null ? response.data as Map<String, dynamic> : null,
            },
          ),
        );
      }
    }

    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final method = err.requestOptions.method;
    final statusCode = err.response?.statusCode ?? 'NA';
    final body = err.response?.data;
    final endpoint = '${err.requestOptions.baseUrl}${err.requestOptions.path}';

    final queryParameters = <String, String>{};

    err.requestOptions.queryParameters.forEach((key, value) {
      queryParameters[key] = '$value';
    });

    if (statusCode == 401) {
      return handler.next(err);
    }

    /// If error is not from Network or any API, Send error as Flutter error so we can read stack trace.
    if (err.error != null) {
      Sentry.captureException(err.error);
    }

    if (err.error == null) {
      final errMessage = body != null ? jsonEncode(body).replaceAll('\\"', '"') : err.message ?? '';

      Sentry.captureEvent(
        SentryEvent(
          level: SentryLevel.error,
          message: SentryMessage(errMessage),
          fingerprint: ['$statusCode', method, endpoint],
          tags: queryParameters,
          exceptions: [
            SentryException(
              type: '[$statusCode] $method $endpoint',
              value: errMessage,
            ),
          ],
        ),
      );
    }

    return handler.next(err);
  }
}

/// Return body in [Map] from [RequestOptions.data]
///
Map<String, dynamic>? _bodyFrom(RequestOptions options) {
  if (options.data == null) {
    return null;
  }

  final json = <String, dynamic>{};
  final data = options.data;

  if (data is FormData) {
    json
      ..addEntries(data.fields)
      ..addEntries(data.files);
  }

  if (data is Map<String, dynamic>) {
    json.addEntries(data.entries);
  }

  return json;
}
