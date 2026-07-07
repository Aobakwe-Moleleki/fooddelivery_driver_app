import 'package:dio/dio.dart';

import 'exceptions.dart';

/// Single source of truth for turning a [DioException] into one of our
/// typed exceptions. Every service-layer method should funnel its catch
/// block through this so a 401 always means the same thing everywhere,
/// a timeout always means the same thing everywhere, etc.
class DioExceptionMapper {
  DioExceptionMapper._();

  static Exception map(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutException();

      case DioExceptionType.connectionError:
        return const NetworkException();

      case DioExceptionType.badCertificate:
        return const ServerException('Insecure connection rejected.');

      case DioExceptionType.cancel:
        return const ServerException('Request was cancelled.');

      case DioExceptionType.badResponse:
        return _mapBadResponse(error);

      case DioExceptionType.unknown:
        return const NetworkException(
          'Unable to reach the server. Check your connection.',
        );
      case DioExceptionType.transformTimeout:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
  }

  static Exception _mapBadResponse(DioException error) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;

    String message = 'Something went wrong. Please try again.';
    if (data is Map<String, dynamic> && data['message'] is String) {
      message = data['message'] as String;
    }

    if (statusCode == 401) {
      return UnauthorizedException(message);
    }

    return ServerException(message, statusCode: statusCode);
  }
}
