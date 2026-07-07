class AppConstants {
  AppConstants._();

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 20);
  static const Duration sendTimeout = Duration(seconds: 20);

  // Secure storage keys
  static const String accessTokenKey = 'ACCESS_TOKEN';
  static const String refreshTokenKey = 'REFRESH_TOKEN';

  // SharedPreferences keys
  static const String themeModeKey = 'THEME_MODE';
  static const String onboardingCompleteKey = 'ONBOARDING_COMPLETE';
  static const String localeKey = 'LOCALE';

  // Hive box names
  static const String authBoxName = 'auth_box';
  static const String ordersCacheBoxName = 'orders_cache_box';

  // Pagination
  static const int defaultPageSize = 20;

  // Location
  static const Duration locationUpdateInterval = Duration(seconds: 10);
  static const double locationDistanceFilterMeters = 15.0;
}
