// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sms_transaction_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SmsTransactionEntityImpl _$$SmsTransactionEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$SmsTransactionEntityImpl(
      rawMessageId: json['rawMessageId'] as String,
      sender: json['sender'] as String,
      dateTime: DateTime.parse(json['dateTime'] as String),
      rawMessage: json['rawMessage'] as String,
      amount: (json['amount'] as num).toDouble(),
      isDebit: json['isDebit'] as bool,
      merchant: json['merchant'] as String?,
      accountNumber: json['accountNumber'] as String?,
      method: $enumDecodeNullable(_$TransactionMethodEnumMap, json['method']) ??
          TransactionMethod.unknown,
      transactionId: json['transactionId'] as String?,
      balance: json['balance'] as String?,
    );

Map<String, dynamic> _$$SmsTransactionEntityImplToJson(
        _$SmsTransactionEntityImpl instance) =>
    <String, dynamic>{
      'rawMessageId': instance.rawMessageId,
      'sender': instance.sender,
      'dateTime': instance.dateTime.toIso8601String(),
      'rawMessage': instance.rawMessage,
      'amount': instance.amount,
      'isDebit': instance.isDebit,
      'merchant': instance.merchant,
      'accountNumber': instance.accountNumber,
      'method': _$TransactionMethodEnumMap[instance.method]!,
      'transactionId': instance.transactionId,
      'balance': instance.balance,
    };

const _$TransactionMethodEnumMap = {
  TransactionMethod.upi: 'upi',
  TransactionMethod.card: 'card',
  TransactionMethod.atm: 'atm',
  TransactionMethod.netbanking: 'netbanking',
  TransactionMethod.imps: 'imps',
  TransactionMethod.neft: 'neft',
  TransactionMethod.rtgs: 'rtgs',
  TransactionMethod.unknown: 'unknown',
};
