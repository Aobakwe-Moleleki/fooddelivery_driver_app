/// Thrown by the *service* layer (the layer that talks to Dio directly).
/// Repositories catch these and translate them into [Failure]s so nothing
/// above the repository layer ever needs to know Dio exists.
class ServerException implements Exception {
  final String message;
  final int? statusCode;
  const ServerException(this.message, {this.statusCode});
}

class NetworkException implements Exception {
  final String message;
  const NetworkException([this.message = 'No internet connection.']);
}

class TimeoutException implements Exception {
  final String message;
  const TimeoutException([this.message = 'The request timed out.']);
}

class UnauthorizedException implements Exception {
  final String message;
  const UnauthorizedException([this.message = 'Unauthorized.']);
}

class CacheException implements Exception {
  final String message;
  const CacheException([this.message = 'No cached data available.']);
}
