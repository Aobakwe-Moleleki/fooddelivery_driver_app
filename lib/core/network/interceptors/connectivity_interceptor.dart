import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../network_info.dart';

/// Short-circuits requests when we already know there's no connection,
/// instead of waiting for a slow OS-level timeout. Repositories still
/// check NetworkInfo themselves for read-cache-when-offline decisions;
/// this interceptor is purely about failing writes/reads fast.
@injectable
class ConnectivityInterceptor extends Interceptor {
  final NetworkInfo networkInfo;

  ConnectivityInterceptor(this.networkInfo);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) {
      return handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          error: 'No internet connection',
        ),
        true,
      );
    }
    handler.next(options);
  }
}
