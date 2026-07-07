import 'dart:convert';

import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/exceptions.dart';
import '../models/user_model.dart';

/// Caches the last-known authenticated user as a JSON string inside the
/// auth_box Hive box. This is intentionally separate from token storage
/// (which lives in SecureStorageService) -- tokens are secrets and
/// belong in secure storage, the user profile is not a secret and is
/// fine in a regular Hive box, which is faster for repeated reads.
@injectable
class AuthLocalService {
  static const String _cachedUserKey = 'cached_user';

  final Box _authBox;

  AuthLocalService(@Named('authBox') this._authBox);

  Future<void> cacheUser(UserModel user) async {
    await _authBox.put(_cachedUserKey, jsonEncode(user.toJson()));
  }

  UserModel getCachedUser() {
    final raw = _authBox.get(_cachedUserKey) as String?;
    if (raw == null) {
      throw const CacheException('No cached user profile found.');
    }
    return UserModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> clearCachedUser() async {
    await _authBox.delete(_cachedUserKey);
  }
}
