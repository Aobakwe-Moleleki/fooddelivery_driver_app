import 'dart:async';
import 'package:injectable/injectable.dart';

/// The auth interceptor lives in core/network and must never import a
/// feature's bloc directly (that would invert the dependency graph).
/// Instead it broadcasts on this notifier; AuthBloc subscribes to it in
/// features/auth and reacts by logging the user out and routing to
/// the login screen. This keeps core/ feature-agnostic.
@lazySingleton
class AuthSessionNotifier {
  final _controller = StreamController<void>.broadcast();

  Stream<void> get onSessionExpired => _controller.stream;

  void notifySessionExpired() {
    if (!_controller.isClosed) {
      _controller.add(null);
    }
  }

  void dispose() {
    _controller.close();
  }
}
