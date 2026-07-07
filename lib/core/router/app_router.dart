import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fooddelivery_driver_app/features/dashboard/presentation/pages/delevery_history_page.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/logic/bloc/auth_bloc.dart';
import '../../features/auth/logic/bloc/auth_state.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/dashboard/presentation/pages/deliveries_page.dart';

import '../../features/dashboard/presentation/pages/earnings_page.dart';
import '../../features/dashboard/presentation/pages/terms_page.dart';

class AppRouter {
  AppRouter._();

  static GoRouter router(AuthBloc authBloc) => GoRouter(
        initialLocation: '/',
        refreshListenable: _AuthBlocListenable(authBloc),
        redirect: (context, state) {
          final authState = authBloc.state;
          final loc = state.matchedLocation;

          final isOnSplash = loc == '/';
          final isOnAuth = loc == '/login' || loc == '/register';

          return authState.when(
            initial: () => null,
            loading: () => null,
            authenticated: (_) => isOnAuth || isOnSplash ? '/dashboard' : null,
            unauthenticated: () => isOnAuth ? null : '/login',
            failure: (_) => null,
          );
        },
        routes: [
          // ── Auth ─────────────────────────────────────────────────────────
          GoRoute(
            path: '/',
            builder: (context, state) => const SplashPage(),
          ),
          GoRoute(
            path: '/login',
            builder: (context, state) => const LoginPage(),
          ),
          GoRoute(
            path: '/register',
            builder: (context, state) => const RegisterPage(),
          ),

          // ── Dashboard ─────────────────────────────────────────────────────
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardPage(),
          ),

          // ── Deliveries ────────────────────────────────────────────────────
          GoRoute(
            path: '/deliveries',
            builder: (context, state) => const DeliveriesPage(),
          ),

          // ── Earnings / Money Portal ───────────────────────────────────────
          GoRoute(
            path: '/earnings',
            builder: (context, state) => const EarningsPage(),
          ),

          // ── Delivery History ──────────────────────────────────────────────
          GoRoute(
            path: '/delivery-history',
            builder: (context, state) => const DeliveryHistoryPage(),
          ),

          // ── Terms & Conditions ────────────────────────────────────────────
          GoRoute(
            path: '/terms',
            builder: (context, state) => const TermsPage(),
          ),
        ],
      );
}

/// Bridges BLoC state changes into the [Listenable] interface that
/// GoRouter's [refreshListenable] expects, so route guards re-evaluate
/// automatically whenever auth state changes.
class _AuthBlocListenable extends ChangeNotifier {
  _AuthBlocListenable(AuthBloc bloc) {
    bloc.stream.listen((_) => notifyListeners());
  }
}