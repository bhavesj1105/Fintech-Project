import 'package:finfix/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  /// Get current authenticated user
  Stream<UserEntity?> get authStateChanges;
  
  /// Get current user
  UserEntity? get currentUser;
  
  /// Sign in with Google
  Future<UserEntity> signInWithGoogle();
  
  /// Sign out
  Future<void> signOut();
  
  /// Delete account
  Future<void> deleteAccount();
}
