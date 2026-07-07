import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../logic/bloc/auth_bloc.dart';
import '../../logic/bloc/auth_event.dart';
import '../../logic/bloc/auth_state.dart';

/// First screen the router shows. Dispatches AuthAppStarted, then
/// listens for the resulting Authenticated/Unauthenticated state and
/// redirects accordingly. Kept dumb on purpose -- all the actual
/// session-resolution logic lives in AuthBloc, this just routes.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(const AuthAppStarted());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          state.whenOrNull(
            authenticated: (_) => context.go('/dashboard'),
            unauthenticated: () => context.go('/login'),
          );
        },
        child: const Center(
          child: Icon(Icons.delivery_dining_rounded, size: 96),
        ),
      ),
    );
  }
}
