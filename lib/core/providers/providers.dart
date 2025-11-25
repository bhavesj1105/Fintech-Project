import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finfix/features/auth/data/datasources/firebase_auth_datasource.dart';
import 'package:finfix/features/auth/data/datasources/firestore_user_datasource.dart';
import 'package:finfix/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:finfix/features/auth/domain/repositories/auth_repository.dart';
import 'package:finfix/features/transactions/data/datasources/firestore_transaction_datasource.dart';
import 'package:finfix/features/transactions/data/repositories/transaction_repository_impl.dart';
import 'package:finfix/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:finfix/features/sms_parser/data/datasources/sms_datasource.dart';
import 'package:finfix/features/sms_parser/data/repositories/sms_repository_impl.dart';
import 'package:finfix/features/sms_parser/domain/repositories/sms_repository.dart';

// Firebase instances
final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});

final firebaseFirestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

final googleSignInProvider = Provider<GoogleSignIn>((ref) {
  return GoogleSignIn();
});

// Data sources
final firebaseAuthDataSourceProvider = Provider<FirebaseAuthDataSource>((ref) {
  return FirebaseAuthDataSource(
    firebaseAuth: ref.watch(firebaseAuthProvider),
    googleSignIn: ref.watch(googleSignInProvider),
  );
});

final firestoreUserDataSourceProvider = Provider<FirestoreUserDataSource>((ref) {
  return FirestoreUserDataSource(
    firestore: ref.watch(firebaseFirestoreProvider),
  );
});

final firestoreTransactionDataSourceProvider =
    Provider<FirestoreTransactionDataSource>((ref) {
  return FirestoreTransactionDataSource(
    firestore: ref.watch(firebaseFirestoreProvider),
  );
});

// Repositories
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    authDataSource: ref.watch(firebaseAuthDataSourceProvider),
    userDataSource: ref.watch(firestoreUserDataSourceProvider),
  );
});

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  return TransactionRepositoryImpl(
    dataSource: ref.watch(firestoreTransactionDataSourceProvider),
  );
});

// SMS Parser providers
final smsDataSourceProvider = Provider((ref) {
  return SmsDataSource();
});

final smsRepositoryProvider = Provider((ref) {
  return SmsRepositoryImpl(
    dataSource: ref.watch(smsDataSourceProvider),
  );
});
