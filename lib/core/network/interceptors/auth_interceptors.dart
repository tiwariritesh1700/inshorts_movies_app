import 'package:dio/dio.dart';
import '../api_constants.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers.addAll({
      'Accept': 'application/json',
      'Authorization': 'Bearer ${ApiConstants.bearerToken}',
    });
    return handler.next(options);
  }
}
