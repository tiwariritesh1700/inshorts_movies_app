import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'api_constants.dart';
import 'interceptors/auth_interceptors.dart';

class NetworkManager {
  late Dio dio;

  NetworkManager._internal() {
    dio = Dio(BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      contentType: 'application/json',
    ));

    dio.interceptors.add(AuthInterceptor());

    // Logging Interceptor for debug
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      logPrint: (obj) {
        if (kDebugMode) print(obj);
      },
    ));

  }

  static Future<NetworkManager> create() async {
    final manager = NetworkManager._internal();
    return manager;
  }

}
