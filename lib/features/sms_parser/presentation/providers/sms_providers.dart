import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finfix/core/providers/providers.dart';
import 'package:finfix/features/sms_parser/domain/entities/sms_transaction_entity.dart';

/// SMS permission status provider
final smsPermissionStatusProvider = FutureProvider<bool>((ref) async {
  final repository = ref.watch(smsRepositoryProvider);
  return await repository.hasPermission();
});

/// SMS controller provider
final smsControllerProvider = Provider<SmsController>((ref) {
  return SmsController(ref);
});

/// SMS transactions state provider
final smsTransactionsProvider =
    StateNotifierProvider<SmsTransactionsNotifier, AsyncValue<List<SmsTransactionEntity>>>(
  (ref) => SmsTransactionsNotifier(ref),
);

/// Controller for SMS operations
class SmsController {
  final Ref _ref;

  SmsController(this._ref);

  /// Request SMS permission
  Future<bool> requestPermission() async {
    final repository = _ref.read(smsRepositoryProvider);
    final granted = await repository.requestPermission();
    
    // Refresh permission status
    _ref.invalidate(smsPermissionStatusProvider);
    
    return granted;
  }

  /// Load transactions from SMS
  Future<void> loadTransactions({int daysBack = 90}) async {
    final notifier = _ref.read(smsTransactionsProvider.notifier);
    await notifier.loadTransactions(daysBack: daysBack);
  }

  /// Get unread financial SMS count
  Future<int> getUnreadCount() async {
    final repository = _ref.read(smsRepositoryProvider);
    return await repository.getUnreadFinancialSmsCount();
  }
}

/// State notifier for SMS transactions
class SmsTransactionsNotifier extends StateNotifier<AsyncValue<List<SmsTransactionEntity>>> {
  final Ref _ref;

  SmsTransactionsNotifier(this._ref) : super(const AsyncValue.data([]));

  Future<void> loadTransactions({int daysBack = 90}) async {
    state = const AsyncValue.loading();

    try {
      final repository = _ref.read(smsRepositoryProvider);
      
      // Check permission first
      final hasPermission = await repository.hasPermission();
      if (!hasPermission) {
        throw Exception('SMS permission not granted');
      }

      // Load transactions
      final transactions = await repository.readTransactionSms(
        daysBack: daysBack,
      );

      state = AsyncValue.data(transactions);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  void clearTransactions() {
    state = const AsyncValue.data([]);
  }
}
