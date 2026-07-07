import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import '../constants/app_constants.dart';
import '../storage/secure_storage_service.dart';
import '../utils/app_logger.dart';
import 'auth_session_notifier.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/connectivity_interceptor.dart';
import 'interceptors/logging_interceptor.dart';
import 'network_info.dart';

/// Builds and owns the single Dio instance the entire app shares.
///
/// Order of the interceptor chain matters:
///   1. ConnectivityInterceptor -- bail out before anything else if offline.
///   2. AuthInterceptor          -- attach token / handle 401 refresh.
///   3. LoggingInterceptor       -- log the final request as it goes over
///      the wire (after auth headers are attached) and the raw response.
///
/// All dependencies are constructor-injected by injectable/get_it, so this
/// class never reaches into a service locator itself.
@lazySingleton
class DioClient {
  final Dio dio;

  DioClient(
    NetworkInfo networkInfo,
    AuthSessionNotifier sessionNotifier,
    SecureStorageService secureStorage,
    AppLogger logger,
  ) : dio = Dio(
          BaseOptions(
            baseUrl: dotenv.env['API_BASE_URL'] ?? '',
            connectTimeout: AppConstants.connectTimeout,
            receiveTimeout: AppConstants.receiveTimeout,
            sendTimeout: kIsWeb ? null : AppConstants.sendTimeout,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        ) {
    dio.interceptors.addAll([
      ConnectivityInterceptor(networkInfo),
      AuthInterceptor(secureStorage, sessionNotifier),
      LoggingInterceptor(logger),
    ]);
  }
}