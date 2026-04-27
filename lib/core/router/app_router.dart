import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/notifiers/auth_notifier.dart';
import '../../features/auth/presentation/pages/login_screen.dart';
import '../../features/dashboard/presentation/pages/dashboard_shell.dart';
import '../../features/assets/presentation/pages/assets_screen.dart';
import '../../features/users/presentation/pages/users_screen.dart';
import '../../features/tickets/presentation/pages/tickets_screen.dart';
import '../../features/reports/presentation/pages/reports_screen.dart';
import '../../features/sectors/presentation/pages/sectors_screen.dart';
import '../../features/suppliers/presentation/pages/suppliers_screen.dart';
import '../../features/asset_types/presentation/pages/asset_types_screen.dart';
import '../../features/assets/presentation/pages/asset_detail_screen.dart';
import '../../features/tickets/presentation/pages/ticket_detail_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final notifier = ValueNotifier<int>(0);

  ref.listen(authNotifierProvider, (_, __) => notifier.value++);
  ref.onDispose(notifier.dispose);

  return GoRouter(
    initialLocation: '/reports',
    refreshListenable: notifier,
    redirect: (context, state) {
      final authState = ref.read(authNotifierProvider);

      if (authState.isLoading) return null;

      final isAuthenticated = authState.valueOrNull != null;
      final isOnLogin = state.matchedLocation == '/login';

      if (!isAuthenticated && !isOnLogin) return '/login';
      if (isAuthenticated && isOnLogin) return '/reports';
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      ShellRoute(
        builder: (context, state, child) => DashboardShell(child: child),
        routes: [
          GoRoute(
            path: '/assets',
            builder: (context, state) => const AssetsPage(),
          ),
          GoRoute(
            path: '/assets/:id',
            builder: (context, state) {
              final id = int.parse(state.pathParameters['id']!);
              return AssetDetailPage(assetId: id);
            },
          ),
          GoRoute(
            path: '/users',
            builder: (context, state) => const UsersPage(),
          ),
          GoRoute(
            path: '/tickets',
            builder: (context, state) => const TicketsPage(),
          ),
          GoRoute(
            path: '/tickets/:id',
            builder: (context, state) {
              final id = int.parse(state.pathParameters['id']!);
              return TicketDetailPage(ticketId: id);
            },
          ),
          GoRoute(
            path: '/reports',
            builder: (context, state) => const ReportsPage(),
          ),
          GoRoute(
            path: '/sectors',
            builder: (context, state) => const SectorsPage(),
          ),
          GoRoute(
            path: '/asset-types',
            builder: (context, state) => const AssetTypesPage(),
          ),
          GoRoute(
            path: '/suppliers',
            builder: (context, state) => const SuppliersPage(),
          ),
        ],
      ),
    ],
  );
});