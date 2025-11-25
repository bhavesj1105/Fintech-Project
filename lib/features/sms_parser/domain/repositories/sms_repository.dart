import 'package:finfix/features/sms_parser/domain/entities/sms_transaction_entity.dart';

/// Repository interface for SMS operations
abstract class SmsRepository {
  /// Check if SMS permission is granted
  Future<bool> hasPermission();

  /// Request SMS permission
  Future<bool> requestPermission();

  /// Read transaction SMS from last N days
  Future<List<SmsTransactionEntity>> readTransactionSms({int daysBack = 90});

  /// Get count of unread financial SMS
  Future<int> getUnreadFinancialSmsCount();
}
