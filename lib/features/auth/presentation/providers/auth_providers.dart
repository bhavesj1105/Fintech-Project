import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finfix/core/providers/providers.dart';
import 'package:finfix/features/auth/domain/entities/user_entity.dart';

// Auth state provider - watches Firebase auth state changes
final authStateProvider = StreamProvider<UserEntity?>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.authStateChanges;
});

// Current user provider
final currentUserProvider = Provider<UserEntity?>((ref) {
  final authState = ref.watch(authStateProvider);
  return authState.when(
    data: (user) => user,
    loading: () => null,
    error: (_, __) => null,
  );
});

// Auth controller provider
final authControllerProvider = Provider<AuthController>((ref) {
  return AuthController(ref);
});

class AuthController {
  final Ref _ref;

  AuthController(this._ref);

  Future<void> signInWithGoogle() async {
    final authRepository = _ref.read(authRepositoryProvider);
    await authRepository.signInWithGoogle();
  }

  Future<void> signOut() async {
    final authRepository = _ref.read(authRepositoryProvider);
    await authRepository.signOut();
  }

  Future<void> deleteAccount() async {
    final authRepository = _ref.read(authRepositoryProvider);
    await authRepository.deleteAccount();
  }
}
