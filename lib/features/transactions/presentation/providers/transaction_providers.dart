import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finfix/core/providers/providers.dart';
import 'package:finfix/features/auth/presentation/providers/auth_providers.dart';
import 'package:finfix/features/transactions/domain/entities/transaction_entity.dart';

// Transactions stream provider
final transactionsProvider = StreamProvider<List<TransactionEntity>>((ref) {
  final user = ref.watch(currentUserProvider);
  
  if (user == null) {
    return Stream.value([]);
  }

  final repository = ref.watch(transactionRepositoryProvider);
  return repository.getTransactions(user.uid);
});

// Transaction controller
final transactionControllerProvider = Provider<TransactionController>((ref) {
  return TransactionController(ref);
});

class TransactionController {
  final Ref _ref;

  TransactionController(this._ref);

  Future<void> createTransaction(TransactionEntity transaction) async {
    final repository = _ref.read(transactionRepositoryProvider);
    await repository.createTransaction(transaction);
  }

  Future<void> updateTransaction(TransactionEntity transaction) async {
    final repository = _ref.read(transactionRepositoryProvider);
    await repository.updateTransaction(transaction);
  }

  Future<void> deleteTransaction(String userId, String transactionId) async {
    final dataSource = _ref.read(firestoreTransactionDataSourceProvider);
    await dataSource.deleteTransaction(userId, transactionId);
  }
}
