import 'package:dio/dio.dart';

class APIBadRequest extends DioException {
  APIBadRequest(RequestOptions requestOptions, Response? response) : super(requestOptions: requestOptions, response: response);

  @override
  String toString() {
    return 'Custom DioException [bad request]: The server cannot or will not process the request due to something that is perceived to be a client error. \nResponse: $response';
  }
}

class APIForbidden extends DioException {
  APIForbidden(RequestOptions requestOptions, Response? response) : super(requestOptions: requestOptions, response: response);

  @override
  String toString() {
    return 'Custom DioException [forbidden]: The server understands the request but refuses to authorize it. \nResponse: $response';
  }
}

class APIUnauthorized extends DioException {
  APIUnauthorized(RequestOptions requestOptions, Response? response) : super(requestOptions: requestOptions, response: response);

  @override
  String toString() {
    return 'Custom DioException [unauthorized]: The client request has not been completed because it lacks valid authentication credentials for the requested resource. \nResponse: $response';
  }
}

class APINotFound extends DioException {
  APINotFound(RequestOptions requestOptions, Response? response) : super(requestOptions: requestOptions, response: response);

  @override
  String toString() {
    return 'Custom DioException [not found]: The server cannot find the requested resource. \nResponse: $response';
  }
}

class APIError extends DioException {
  APIError(RequestOptions requestOptions, Response? response) : super(requestOptions: requestOptions, response: response);

  @override
  String toString() {
    return 'Custom DioException [server error]: The server encountered an unexpected condition that prevented it from fulfilling the request. \nResponse: $response';
  }
}

class APIConflict extends DioException {
  APIConflict(RequestOptions requestOptions, Response? response) : super(requestOptions: requestOptions, response: response);

  @override
  String toString() {
    return 'Custom DioException [conflict]: The request conflict with the current state of the target resource. \nResponse: $response';
  }
}
