import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';

/// Every part of the app logs through here instead of importing the
/// `logger` package directly -- so swapping log providers (e.g. to pipe
/// into Crashlytics/Sentry in release) is a one-file change.
@lazySingleton
class AppLogger {
  final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 100,
      colors: true,
      printEmojis: true,
    ),
  );

  void d(String message) {
    if (kDebugMode) _logger.d(message);
  }

  void i(String message) {
    if (kDebugMode) _logger.i(message);
  }

  void w(String message) {
    if (kDebugMode) _logger.w(message);
  }

  void e(String message, [Object? error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
    // Hook point: forward to Crashlytics/Sentry here in production.
  }
}
