import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:finfix/features/transactions/domain/entities/transaction_entity.dart';

class FirestoreTransactionDataSource {
  final FirebaseFirestore _firestore;

  FirestoreTransactionDataSource({
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Get transactions collection reference for a user
  CollectionReference _transactionsCollection(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('transactions');
  }

  /// Get all transactions for a user
  Stream<List<TransactionEntity>> getTransactions(String userId) {
    return _transactionsCollection(userId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return TransactionEntity.fromJson({...data, 'id': doc.id});
      }).toList();
    });
  }

  /// Get a single transaction by ID
  Future<TransactionEntity?> getTransactionById(
    String userId,
    String transactionId,
  ) async {
    final doc = await _transactionsCollection(userId).doc(transactionId).get();

    if (!doc.exists) return null;

    final data = doc.data() as Map<String, dynamic>;
    return TransactionEntity.fromJson({...data, 'id': doc.id});
  }

  /// Create a new transaction
  Future<void> createTransaction(TransactionEntity transaction) async {
    final data = transaction.toJson();
    data.remove('id'); // Remove ID as Firestore will generate it

    await _transactionsCollection(transaction.userId).add(data);
  }

  /// Update an existing transaction
  Future<void> updateTransaction(TransactionEntity transaction) async {
    final data = transaction.toJson();
    data.remove('id'); // Remove ID from the data

    await _transactionsCollection(transaction.userId)
        .doc(transaction.id)
        .update(data);
  }

  /// Delete a transaction
  Future<void> deleteTransaction(String userId, String transactionId) async {
    await _transactionsCollection(userId).doc(transactionId).delete();
  }
}
