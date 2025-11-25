import 'package:freezed_annotation/freezed_annotation.dart';

part 'sms_transaction_entity.freezed.dart';
part 'sms_transaction_entity.g.dart';

enum TransactionMethod { upi, card, atm, netbanking, imps, neft, rtgs, unknown }

@freezed
class SmsTransactionEntity with _$SmsTransactionEntity {
  const factory SmsTransactionEntity({
    required String rawMessageId,
    required String sender,
    required DateTime dateTime,
    required String rawMessage,
    required double amount,
    required bool isDebit, // true for debit/expense, false for credit/income
    String? merchant,
    String? accountNumber,
    @Default(TransactionMethod.unknown) TransactionMethod method,
    String? transactionId,
    String? balance,
  }) = _SmsTransactionEntity;

  factory SmsTransactionEntity.fromJson(Map<String, dynamic> json) =>
      _$SmsTransactionEntityFromJson(json);
}
