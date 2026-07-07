import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../utils/app_logger.dart';

/// Logs requests/responses/errors through AppLogger (which itself only
/// prints in debug builds). Kept as its own interceptor so it can be
/// removed from the chain entirely for release builds without touching
/// AuthInterceptor or ConnectivityInterceptor.
@injectable
class LoggingInterceptor extends Interceptor {
  final AppLogger logger;

  LoggingInterceptor(this.logger);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      logger.d(
        '--> ${options.method} ${options.uri}\n'
        'Headers: ${options.headers}\n'
        'Body: ${options.data}',
      );
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      logger.d(
        '<-- ${response.statusCode} ${response.requestOptions.uri}\n'
        'Body: ${response.data}',
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      logger.e(
        '<-- ERROR ${err.response?.statusCode} ${err.requestOptions.uri}\n'
        '${err.message}',
      );
    }
    handler.next(err);
  }
}
