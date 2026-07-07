import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// Dispatched once on app boot to resolve the initial route (splash ->
/// dashboard or splash -> login) from whatever session state exists.
class AuthAppStarted extends AuthEvent {
  const AuthAppStarted();
}

class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginRequested({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class AuthRegisterRequested extends AuthEvent {
  final String fullName;
  final String email;
  final String phone;
  final String password;
  final String confirmPassword;

  const AuthRegisterRequested({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.password,
    required this.confirmPassword,
  });

  @override
  List<Object?> get props =>
      [fullName, email, phone, password, confirmPassword];
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

/// Fired internally when AuthSessionNotifier reports a refresh-token
/// failure (e.g. revoked/expired refresh token) anywhere in the app --
/// not just from an explicit user action.
class AuthSessionExpired extends AuthEvent {
  const AuthSessionExpired();
}
