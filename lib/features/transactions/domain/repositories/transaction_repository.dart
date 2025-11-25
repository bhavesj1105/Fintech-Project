import 'package:finfix/features/transactions/domain/entities/transaction_entity.dart';

abstract class TransactionRepository {
  /// Get all transactions for a user
  Stream<List<TransactionEntity>> getTransactions(String userId);
  
  /// Get a single transaction by ID
  Future<TransactionEntity?> getTransactionById(String transactionId);
  
  /// Create a new transaction
  Future<void> createTransaction(TransactionEntity transaction);
  
  /// Update an existing transaction
  Future<void> updateTransaction(TransactionEntity transaction);
  
  /// Delete a transaction
  Future<void> deleteTransaction(String transactionId);
}
