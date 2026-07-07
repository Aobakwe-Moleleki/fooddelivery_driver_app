/// Centralized endpoint paths. Base URL comes from .env so staging/
/// production builds point at different backends without code changes.
class ApiEndpoints {
  ApiEndpoints._();

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String refreshToken = '/auth/refresh';
  static const String logout = '/auth/logout';
  static const String me = '/auth/me';

  // Driver / dashboard
  static const String driverStatus = '/driver/status';
  static const String driverStats = '/driver/stats';

  // Orders
  static const String orders = '/orders';
  static String orderById(String id) => '/orders/$id';
  static String acceptOrder(String id) => '/orders/$id/accept';
  static String rejectOrder(String id) => '/orders/$id/reject';
  static String updateOrderStatus(String id) => '/orders/$id/status';

  // Location
  static const String updateLocation = '/driver/location';

  // Profile
  static const String profile = '/driver/profile';
  static const String uploadAvatar = '/driver/profile/avatar';

  // Notifications
  static const String registerDeviceToken = '/notifications/register-token';
}
