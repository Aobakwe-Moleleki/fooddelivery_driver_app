import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../models/user_model.dart';

/// The bloc depends only on this interface, never on AuthApiService or
/// AuthLocalService directly -- that's what makes it possible to swap
/// the data source (e.g. for tests, or a future GraphQL backend)
/// without touching presentation or logic.
abstract class AuthRepository {
  Future<Either<Failure, UserModel>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserModel>> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
  });

  /// Tries network first; falls back to the local cache if offline.
  /// This is what lets AppStarted resolve instantly from cache while a
  /// background refresh happens, instead of blocking on a spinner.
  Future<Either<Failure, UserModel>> getCurrentUser();

  Future<Either<Failure, Unit>> logout();

  Future<bool> hasActiveSession();
}
