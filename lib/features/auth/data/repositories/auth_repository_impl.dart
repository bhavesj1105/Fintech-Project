import 'package:finfix/features/auth/data/datasources/firebase_auth_datasource.dart';
import 'package:finfix/features/auth/data/datasources/firestore_user_datasource.dart';
import 'package:finfix/features/auth/domain/entities/user_entity.dart';
import 'package:finfix/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDataSource _authDataSource;
  final FirestoreUserDataSource _userDataSource;

  AuthRepositoryImpl({
    required FirebaseAuthDataSource authDataSource,
    required FirestoreUserDataSource userDataSource,
  })  : _authDataSource = authDataSource,
        _userDataSource = userDataSource;

  @override
  Stream<UserEntity?> get authStateChanges => _authDataSource.authStateChanges;

  @override
  UserEntity? get currentUser => _authDataSource.currentUser;

  @override
  Future<UserEntity> signInWithGoogle() async {
    final user = await _authDataSource.signInWithGoogle();
    
    // Save user to Firestore
    await _userDataSource.saveUser(user);
    
    return user;
  }

  @override
  Future<void> signOut() async {
    await _authDataSource.signOut();
  }

  @override
  Future<void> deleteAccount() async {
    final user = currentUser;
    if (user != null) {
      // Delete user data from Firestore
      await _userDataSource.deleteUser(user.uid);
      
      // Delete Firebase Auth account
      await _authDataSource.deleteAccount();
    }
  }
}
