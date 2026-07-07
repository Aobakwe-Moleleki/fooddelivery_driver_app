import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:fooddelivery_driver_app/core/constants/api_endpoints.dart';
import 'package:fooddelivery_driver_app/core/network/auth_session_notifier.dart';
import 'package:fooddelivery_driver_app/core/storage/secure_storage_service.dart';
import 'package:injectable/injectable.dart';

/// Handles two jobs that have to live in the same place because they
/// share state (the refresh-in-flight flag):
///
/// 1. Attach `Authorization: Bearer <token>` to every outgoing request.
/// 2. On a 401, pause all in-flight requests, refresh the token exactly
///    once, then either retry everything with the new token or, if the
///    refresh itself fails, clear the session and notify the app.
@injectable
class AuthInterceptor extends Interceptor {
  final SecureStorageService secureStorage;
  final AuthSessionNotifier sessionNotifier;
  final String _baseUrl;

  AuthInterceptor(this.secureStorage, this.sessionNotifier)
      : _baseUrl = dotenv.env['BASE_URL'] ?? '';

  bool _isRefreshing = false;
  final List<_QueuedRequest> _requestQueue = [];

  // A bare Dio instance with no interceptors, used only for the refresh
  // call itself -- if this also carried AuthInterceptor we'd recurse
  // forever the moment a refresh call itself 401s.
  late final Dio _refreshDio = Dio(BaseOptions(baseUrl: _baseUrl));

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Skip attaching a token to the auth endpoints themselves.
    final isAuthEndpoint = options.path == ApiEndpoints.login ||
        options.path == ApiEndpoints.register ||
        options.path == ApiEndpoints.refreshToken;

    if (!isAuthEndpoint) {
      final token = await secureStorage.getAccessToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final isUnauthorized = err.response?.statusCode == 401;
    final isRefreshCall = err.requestOptions.path == ApiEndpoints.refreshToken;

    if (!isUnauthorized || isRefreshCall) {
      return handler.next(err);
    }

    // Queue this request's retry until the in-flight refresh resolves.
    if (_isRefreshing) {
      _requestQueue.add(_QueuedRequest(err.requestOptions, handler));
      return;
    }

    _isRefreshing = true;

    try {
      final newAccessToken = await _refreshAccessToken();
      _retryQueuedRequests(newAccessToken);
      final retried = await _retry(err.requestOptions, newAccessToken);
      handler.resolve(retried);
    } catch (_) {
      _failQueuedRequests(err);
      await secureStorage.clearTokens();
      sessionNotifier.notifySessionExpired();
      handler.next(err);
    } finally {
      _isRefreshing = false;
    }
  }

  Future<String> _refreshAccessToken() async {
    final refreshToken = await secureStorage.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiEndpoints.refreshToken),
        error: 'No refresh token available',
      );
    }

    final response = await _refreshDio.post(
      ApiEndpoints.refreshToken,
      data: {'refreshToken': refreshToken},
    );

    final newAccessToken = response.data['accessToken'] as String;
    final newRefreshToken = response.data['refreshToken'] as String;

    await secureStorage.saveTokens(
      accessToken: newAccessToken,
      refreshToken: newRefreshToken,
    );

    return newAccessToken;
  }

  Future<Response<dynamic>> _retry(
    RequestOptions requestOptions,
    String newAccessToken,
  ) {
    final options = Options(
      method: requestOptions.method,
      headers: {
        ...requestOptions.headers,
        'Authorization': 'Bearer $newAccessToken',
      },
    );

    return _refreshDio.request<dynamic>(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
    );
  }

  void _retryQueuedRequests(String newAccessToken) {
    for (final queued in _requestQueue) {
      _retry(queued.requestOptions, newAccessToken).then(
        (response) => queued.handler.resolve(response),
        onError: (e) => queued.handler.next(
          e is DioException
              ? e
              : DioException(requestOptions: queued.requestOptions, error: e),
        ),
      );
    }
    _requestQueue.clear();
  }

  void _failQueuedRequests(DioException originalError) {
    for (final queued in _requestQueue) {
      queued.handler.next(originalError);
    }
    _requestQueue.clear();
  }
}

class _QueuedRequest {
  final RequestOptions requestOptions;
  final ErrorInterceptorHandler handler;

  _QueuedRequest(this.requestOptions, this.handler);
}