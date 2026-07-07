import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/auth_session_notifier.dart';
import '../../data/repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;
  final AuthSessionNotifier _sessionNotifier;

  StreamSubscription<void>? _sessionExpiredSubscription;

  AuthBloc(this._authRepository, this._sessionNotifier)
      : super(const AuthState.initial()) {
    on<AuthAppStarted>(_onAppStarted);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthRegisterRequested>(_onRegisterRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
    on<AuthSessionExpired>(_onSessionExpired);

    // AuthInterceptor lives in core/network and can't depend on this
    // bloc directly, so it broadcasts here instead. We turn that signal
    // into a normal bloc event so it goes through the same event queue
    // (and is therefore safe to fire concurrently with anything else).
    _sessionExpiredSubscription = _sessionNotifier.onSessionExpired.listen(
      (_) => add(const AuthSessionExpired()),
    );
  }

  Future<void> _onAppStarted(
    AuthAppStarted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    final hasSession = await _authRepository.hasActiveSession();
    if (!hasSession) {
      emit(const AuthState.unauthenticated());
      return;
    }

    final result = await _authRepository.getCurrentUser();
    result.fold(
      (failure) => emit(const AuthState.unauthenticated()),
      (user) => emit(AuthState.authenticated(user)),
    );
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    final result = await _authRepository.login(
      email: event.email,
      password: event.password,
    );

    result.fold(
      (failure) {
        emit(AuthState.failure(failure.message));
        emit(const AuthState.unauthenticated());
      },
      (user) => emit(AuthState.authenticated(user)),
    );
  }

  Future<void> _onRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (event.password != event.confirmPassword) {
      emit(const AuthState.failure('Passwords do not match.'));
      emit(const AuthState.unauthenticated());
      return;
    }

    emit(const AuthState.loading());

    final result = await _authRepository.register(
      fullName: event.fullName,
      email: event.email,
      phone: event.phone,
      password: event.password,
    );

    result.fold(
      (failure) {
        emit(AuthState.failure(failure.message));
        emit(const AuthState.unauthenticated());
      },
      (user) => emit(AuthState.authenticated(user)),
    );
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    await _authRepository.logout();
    emit(const AuthState.unauthenticated());
  }

  Future<void> _onSessionExpired(
    AuthSessionExpired event,
    Emitter<AuthState> emit,
  ) async {
    // Tokens are already cleared by AuthInterceptor before this fires;
    // we just need the UI to fall back to the login screen.
    emit(const AuthState.failure('Session expired. Please log in again.'));
    emit(const AuthState.unauthenticated());
  }

  @override
  Future<void> close() {
    _sessionExpiredSubscription?.cancel();
    return super.close();
  }
}
