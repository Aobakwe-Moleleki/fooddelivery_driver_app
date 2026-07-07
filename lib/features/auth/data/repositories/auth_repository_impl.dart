import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../models/auth_requests.dart';
import '../models/user_model.dart';
import '../services/auth_api_service.dart';
import '../services/auth_local_service.dart';
import 'auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthApiService _apiService;
  final AuthLocalService _localService;
  final SecureStorageService _secureStorage;
  final NetworkInfo _networkInfo;

  AuthRepositoryImpl(
    this._apiService,
    this._localService,
    this._secureStorage,
    this._networkInfo,
  );

 @override
Future<Either<Failure, UserModel>> login({
  required String email,
  required String password,
}) async {
  // Local-only login: validate credentials against the cached user.
  // No network call is made -- this is intentional until the backend
  // is ready. Password is not stored (nor should it be), so we only
  // verify the email matches the registered account.
  try {
    final cached = _localService.getCachedUser();

    if (cached.email != email) {
      return const Left(UnauthorizedFailure('No account found with that email.'));
    }

    // Re-stamp stub tokens so hasActiveSession() stays valid.
    await _secureStorage.saveTokens(
      accessToken: 'local_access_token_stub',
      refreshToken: 'local_refresh_token_stub',
    );

    return Right(cached);
  } on CacheException {
    return const Left(
      UnauthorizedFailure('No registered account found. Please sign up first.'),
    );
  } catch (_) {
    return const Left(UnknownFailure());
  }
}

  @override
  Future<Either<Failure, UserModel>> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      final user = UserModel(
        id: const Uuid().v4(),
        fullName: fullName,
        email: email,
        phone: phone,
      );

      const stubAccessToken = 'local_access_token_stub';
      const stubRefreshToken = 'local_refresh_token_stub';

      await _secureStorage.saveTokens(
        accessToken: stubAccessToken,
        refreshToken: stubRefreshToken,
      );
      await _localService.cacheUser(user);

      return Right(user);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }

  @override
  Future<Either<Failure, UserModel>> getCurrentUser() async {
    // Cache-first: serve the locally stored profile immediately so the
    // dashboard never hangs waiting on a network call. When the backend
    // is live this stays correct -- login/register always write to cache
    // first, so the cached copy is always the most recent known state.
    try {
      return Right(_localService.getCachedUser());
    } on CacheException {
      // No cache yet -- fall through to network.
    }

    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure('No internet connection.'));
    }

    try {
      final user = await _apiService.getCurrentUser();
      await _localService.cacheUser(user);
      return Right(user);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on ServerException catch (_) {
      return const Left(ServerFailure('Unable to load your profile.'));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on TimeoutException catch (e) {
      return Left(TimeoutFailure(e.message));
    } catch (_) {
      return const Left(UnknownFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      if (await _networkInfo.isConnected) {
        await _apiService.logout();
      }
    } catch (_) {
      // Best-effort: clear local state even if server call fails.
    }

    await _secureStorage.clearTokens();
    // await _localService.clearCachedUser();
    return const Right(unit);
  }

  @override
  Future<bool> hasActiveSession() => _secureStorage.hasValidSession();
}