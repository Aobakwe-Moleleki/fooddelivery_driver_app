import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/user_model.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  /// Shown only on the very first frame before AuthAppStarted resolves.
  const factory AuthState.initial() = AuthInitial;

  /// Login/Register/session-check in flight.
  const factory AuthState.loading() = AuthLoading;

  const factory AuthState.authenticated(UserModel user) = AuthAuthenticated;

  const factory AuthState.unauthenticated() = AuthUnauthenticated;

  /// A login/register/session-check attempt failed. The bloc always
  /// follows this with an `unauthenticated()` emission right after, so
  /// screens that only care about routing can ignore `failure` entirely
  /// and just listen for `unauthenticated`/`authenticated`.
  const factory AuthState.failure(String message) = AuthFailure;
}
