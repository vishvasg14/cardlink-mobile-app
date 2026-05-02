import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../presentation/providers/auth_provider.dart';
import '../presentation/screens/auth/login_screen.dart';
import '../presentation/screens/auth/register_screen.dart';
import '../presentation/screens/home/home_screen.dart';
import '../presentation/screens/cards/cards_screen.dart';
import '../presentation/screens/cards/card_detail_screen.dart';
import '../presentation/screens/scan/scan_screen.dart';
import '../presentation/screens/scan/scan_result_screen.dart';
import '../presentation/screens/categories/categories_screen.dart';
import '../presentation/screens/events/events_screen.dart';
import '../presentation/screens/profile/profile_screen.dart';
import '../presentation/screens/profile/my_card_screen.dart';
import '../presentation/screens/admin/admin_dashboard_screen.dart';
import '../presentation/widgets/main_scaffold.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isAuth = authState.value?.isAuthenticated ?? false;
      final isAuthRoute = state.matchedLocation == '/login' || state.matchedLocation == '/register';
      final isAdminRoute = state.matchedLocation.startsWith('/admin');

      if (!isAuth && !isAuthRoute) return '/login';
      if (isAuth && isAuthRoute) return '/home';
      if (isAdminRoute && !(authState.value?.isAdmin ?? false)) return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/register', builder: (context, state) => const RegisterScreen()),
      ShellRoute(
        builder: (context, state, child) => MainScaffold(child: child),
        routes: [
          GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
          GoRoute(path: '/cards', builder: (context, state) => const CardsScreen()),
          GoRoute(path: '/cards/:id', builder: (context, state) {
            final id = state.pathParameters['id']!;
            return CardDetailScreen(cardId: id);
          }),
          GoRoute(path: '/scan', builder: (context, state) => const ScanScreen()),
          GoRoute(path: '/scan/result', builder: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            return ScanResultScreen(cardData: extra ?? {});
          }),
          GoRoute(path: '/categories', builder: (context, state) => const CategoriesScreen()),
          GoRoute(path: '/events', builder: (context, state) => const EventsScreen()),
          GoRoute(path: '/profile', builder: (context, state) => const ProfileScreen()),
          GoRoute(path: '/my-card', builder: (context, state) => const MyCardScreen()),
          GoRoute(path: '/admin', builder: (context, state) => const AdminDashboardScreen()),
        ],
      ),
    ],
  );
});
