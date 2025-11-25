import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:telephony/telephony.dart';
import 'package:finfix/core/utils/sms_transaction_parser.dart';
import 'package:finfix/features/sms_parser/domain/entities/sms_transaction_entity.dart';

/// Data source for reading SMS messages on Android
class SmsDataSource {
  final Telephony _telephony;

  SmsDataSource({Telephony? telephony})
      : _telephony = telephony ?? Telephony.instance;

  /// Check if SMS permission is granted
  Future<bool> hasPermission() async {
    if (!Platform.isAndroid) {
      return false;
    }
    final status = await Permission.sms.status;
    return status.isGranted;
  }

  /// Request SMS permission
  Future<bool> requestPermission() async {
    if (!Platform.isAndroid) {
      throw UnsupportedError('SMS reading is only supported on Android');
    }

    final status = await Permission.sms.request();
    return status.isGranted;
  }

  /// Read SMS messages from the last N days
  Future<List<SmsMessage>> readSms({int daysBack = 90}) async {
    if (!Platform.isAndroid) {
      throw UnsupportedError('SMS reading is only supported on Android');
    }

    // Check permission
    final hasPermission = await this.hasPermission();
    if (!hasPermission) {
      throw Exception('SMS permission not granted');
    }

    try {
      // Calculate date threshold (90 days back)
      final dateThreshold = DateTime.now().subtract(Duration(days: daysBack));
      final timestampThreshold = dateThreshold.millisecondsSinceEpoch;

      // Read inbox messages
      final messages = await _telephony.getInboxSms(
        columns: [
          SmsColumn.ID,
          SmsColumn.ADDRESS,
          SmsColumn.BODY,
          SmsColumn.DATE,
          SmsColumn.DATE_SENT,
        ],
        filter: SmsFilter.where(SmsColumn.DATE)
            .greaterThanOrEqualTo(timestampThreshold.toString()),
        sortOrder: [OrderBy(SmsColumn.DATE, sort: Sort.DESC)],
      );

      return messages;
    } catch (e) {
      throw Exception('Failed to read SMS: $e');
    }
  }

  /// Read and parse transaction SMS messages
  Future<List<SmsTransactionEntity>> readTransactionSms({
    int daysBack = 90,
  }) async {
    final messages = await readSms(daysBack: daysBack);
    final transactions = <SmsTransactionEntity>[];

    for (final message in messages) {
      // Check if sender is a financial institution
      final sender = message.address ?? '';
      if (!SmsTransactionParser.isFinancialSender(sender)) {
        continue;
      }

      // Parse transaction
      final transaction = SmsTransactionParser.parseTransaction(
        messageId: message.id?.toString() ?? '',
        sender: sender,
        body: message.body ?? '',
        date: message.date != null ? DateTime.fromMillisecondsSinceEpoch(message.date as int) : DateTime.now(),
      );

      if (transaction != null) {
        transactions.add(transaction);
      }
    }

    return transactions;
  }

  /// Get count of unread financial SMS
  Future<int> getUnreadFinancialSmsCount() async {
    if (!Platform.isAndroid) {
      return 0;
    }

    final hasPermission = await this.hasPermission();
    if (!hasPermission) {
      return 0;
    }

    try {
      final messages = await _telephony.getInboxSms(
        columns: [SmsColumn.ADDRESS, SmsColumn.READ],
        filter: SmsFilter.where(SmsColumn.READ).equals('0'),
      );

      // Count messages from financial senders
      return messages
          .where((msg) =>
              SmsTransactionParser.isFinancialSender(msg.address ?? ''))
          .length;
    } catch (e) {
      return 0;
    }
  }

  /// Get permission status details
  Future<PermissionStatus> getPermissionStatus() async {
    if (!Platform.isAndroid) {
      return PermissionStatus.denied;
    }
    return await Permission.sms.status;
  }

  /// Open app settings for manual permission grant
  Future<bool> openAppSettings() async {
    return await openAppSettings();
  }
}
