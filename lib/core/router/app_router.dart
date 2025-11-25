import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:finfix/features/auth/presentation/providers/auth_providers.dart';
import 'package:finfix/features/auth/presentation/screens/login_screen.dart';
import 'package:finfix/features/home/presentation/screens/home_screen.dart';
import 'package:finfix/features/sms_parser/presentation/screens/sms_import_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final isLoading = authState.isLoading;
      final isLoggedIn = authState.value != null;
      final isGoingToLogin = state.matchedLocation == '/login';
      final isGoingToSplash = state.matchedLocation == '/splash';

      // Show splash while loading
      if (isLoading && !isGoingToSplash) {
        return '/splash';
      }

      // If not logged in and not going to login, redirect to login
      if (!isLoading && !isLoggedIn && !isGoingToLogin) {
        return '/login';
      }

      // If logged in and going to login or splash, redirect to home
      if (!isLoading && isLoggedIn && (isGoingToLogin || isGoingToSplash)) {
        return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/sms-import',
        builder: (context, state) => const SmsImportScreen(),
      ),
    ],
  );
});

// Simple splash screen
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
