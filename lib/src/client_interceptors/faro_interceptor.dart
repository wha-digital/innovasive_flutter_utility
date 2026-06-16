import 'dart:convert';

import '../../innovasive_flutter_utility.dart';

const _kFaroSpanKey = '_faro_span';
const _kFaroStartTimeKey = '_faro_start_time';

class FaroInterceptor extends InterceptorsWrapper {
  final String appStage;

  FaroInterceptor({
    required this.appStage,
  });

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // --- Distributed tracing: start span and inject W3C traceparent header ---
    final span = Faro().startSpanManual(
      '${options.method} ${options.path}',
      attributes: {
        'http.method': options.method,
        'http.url': options.uri.toString(),
      },
    );
    options.extra[_kFaroSpanKey] = span;
    options.extra[_kFaroStartTimeKey] = DateTime.now().millisecondsSinceEpoch;
    options.headers['traceparent'] = '00-${span.traceId}-${span.spanId}-01';

    // --- Logs ---
    Faro().pushLog(
      'HTTP Request: ${options.method} ${options.uri}',
      level: LogLevel.info,
      context: {
        'url': options.uri.toString(),
        'method': options.method,
        'body': appStage != AppStage.prod.name ? _bodyFrom(options) : null,
        'query_parameters': options.queryParameters.isNotEmpty ? options.queryParameters : null,
      },
    );

    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final span = response.requestOptions.extra[_kFaroSpanKey] as Span?;
    final startTime = response.requestOptions.extra[_kFaroStartTimeKey] as int?;
    final duration = startTime != null ? DateTime.now().millisecondsSinceEpoch - startTime : null;

    // --- Measurements: HTTP response timing ---
    if (duration != null) {
      Faro().pushMeasurement({
        'duration_ms': duration.toDouble(),
        'status_code': (response.statusCode ?? 0).toDouble(),
      }, 'http_response');
    }

    // --- Traces: end span ---
    if (span != null && !span.wasEnded) {
      span.setAttribute('http.status_code', '${response.statusCode ?? 0}');
      span.setStatus(SpanStatusCode.ok);
      span.end();
    }

    // --- Logs (non-prod only) ---
    if (appStage != AppStage.prod.name) {
      if (response.requestOptions.data != null) {
        Faro().pushLog(
          'HTTP Response: ${response.statusCode ?? 'NA'}',
          level: LogLevel.info,
          context: {
            'url': response.requestOptions.uri.toString(),
            'method': response.requestOptions.method,
            'status_code': response.statusCode ?? 'NA',
            'response': response.data != null ? response.data as Map<String, dynamic> : null,
          },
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

    final span = err.requestOptions.extra[_kFaroSpanKey] as Span?;
    final startTime = err.requestOptions.extra[_kFaroStartTimeKey] as int?;
    final duration = startTime != null ? DateTime.now().millisecondsSinceEpoch - startTime : null;

    // --- Measurements: HTTP error timing ---
    if (duration != null) {
      Faro().pushMeasurement({
        'duration_ms': duration.toDouble(),
        'status_code': (err.response?.statusCode ?? 0).toDouble(),
      }, 'http_response');
    }

    // --- Traces: end span with error ---
    if (span != null && !span.wasEnded) {
      span.setAttribute('http.status_code', '${err.response?.statusCode ?? 0}');
      span.setStatus(SpanStatusCode.error, message: err.message);
      span.end();
    }

    final queryParameters = <String, String>{};
    err.requestOptions.queryParameters.forEach((key, value) {
      queryParameters[key] = '$value';
    });

    if (statusCode == 401) {
      return handler.next(err);
    }

    /// If error is not from Network or any API, Send error as Flutter error so we can read stack trace.
    if (err.error != null) {
      Faro().pushError(
        type: 'DioException',
        value: err.error.toString(),
        stacktrace: err.stackTrace,
      );
    }

    if (err.error == null) {
      final errMessage = body != null ? jsonEncode(body).replaceAll('\\"', '"') : err.message ?? '';

      Faro().pushError(
        type: '[$statusCode] $method $endpoint',
        value: errMessage,
        context: queryParameters,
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
