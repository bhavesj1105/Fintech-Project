import 'package:finfix/features/transactions/data/datasources/firestore_transaction_datasource.dart';
import 'package:finfix/features/transactions/domain/entities/transaction_entity.dart';
import 'package:finfix/features/transactions/domain/repositories/transaction_repository.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final FirestoreTransactionDataSource _dataSource;

  TransactionRepositoryImpl({
    required FirestoreTransactionDataSource dataSource,
  }) : _dataSource = dataSource;

  @override
  Stream<List<TransactionEntity>> getTransactions(String userId) {
    return _dataSource.getTransactions(userId);
  }

  @override
  Future<TransactionEntity?> getTransactionById(String transactionId) {
    // Note: This would need userId passed in or stored somewhere
    throw UnimplementedError('getTransactionById needs userId context');
  }

  @override
  Future<void> createTransaction(TransactionEntity transaction) async {
    await _dataSource.createTransaction(transaction);
  }

  @override
  Future<void> updateTransaction(TransactionEntity transaction) async {
    await _dataSource.updateTransaction(transaction);
  }

  @override
  Future<void> deleteTransaction(String transactionId) async {
    // Note: This would need userId passed in or stored somewhere
    throw UnimplementedError('deleteTransaction needs userId context');
  }
}
