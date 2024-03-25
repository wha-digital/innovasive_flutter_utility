import 'package:dio/dio.dart';

import '../helpers/logger.dart';

class GuardInterceptor extends InterceptorsWrapper {
  final void Function(RequestOptions options)? requestHandler;
  final void Function(Response<dynamic> response)? responseHandler;
  final void Function(DioException err)? errorHandler;

  GuardInterceptor({
    required this.requestHandler,
    required this.responseHandler,
    required this.errorHandler,
  });

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    requestHandler?.call(options);
    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    responseHandler?.call(response);
    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.type == DioExceptionType.unknown) llog(err);

    errorHandler?.call(err);
    return handler.next(err);
  }
}
