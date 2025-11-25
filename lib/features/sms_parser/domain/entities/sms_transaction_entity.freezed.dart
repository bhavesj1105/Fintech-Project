// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sms_transaction_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SmsTransactionEntity _$SmsTransactionEntityFromJson(Map<String, dynamic> json) {
  return _SmsTransactionEntity.fromJson(json);
}

/// @nodoc
mixin _$SmsTransactionEntity {
  String get rawMessageId => throw _privateConstructorUsedError;
  String get sender => throw _privateConstructorUsedError;
  DateTime get dateTime => throw _privateConstructorUsedError;
  String get rawMessage => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  bool get isDebit =>
      throw _privateConstructorUsedError; // true for debit/expense, false for credit/income
  String? get merchant => throw _privateConstructorUsedError;
  String? get accountNumber => throw _privateConstructorUsedError;
  TransactionMethod get method => throw _privateConstructorUsedError;
  String? get transactionId => throw _privateConstructorUsedError;
  String? get balance => throw _privateConstructorUsedError;

  /// Serializes this SmsTransactionEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SmsTransactionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SmsTransactionEntityCopyWith<SmsTransactionEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SmsTransactionEntityCopyWith<$Res> {
  factory $SmsTransactionEntityCopyWith(SmsTransactionEntity value,
          $Res Function(SmsTransactionEntity) then) =
      _$SmsTransactionEntityCopyWithImpl<$Res, SmsTransactionEntity>;
  @useResult
  $Res call(
      {String rawMessageId,
      String sender,
      DateTime dateTime,
      String rawMessage,
      double amount,
      bool isDebit,
      String? merchant,
      String? accountNumber,
      TransactionMethod method,
      String? transactionId,
      String? balance});
}

/// @nodoc
class _$SmsTransactionEntityCopyWithImpl<$Res,
        $Val extends SmsTransactionEntity>
    implements $SmsTransactionEntityCopyWith<$Res> {
  _$SmsTransactionEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SmsTransactionEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rawMessageId = null,
    Object? sender = null,
    Object? dateTime = null,
    Object? rawMessage = null,
    Object? amount = null,
    Object? isDebit = null,
    Object? merchant = freezed,
    Object? accountNumber = freezed,
    Object? method = null,
    Object? transactionId = freezed,
    Object? balance = freezed,
  }) {
    return _then(_value.copyWith(
      rawMessageId: null == rawMessageId
          ? _value.rawMessageId
          : rawMessageId // ignore: cast_nullable_to_non_nullable
              as String,
      sender: null == sender
          ? _value.sender
          : sender // ignore: cast_nullable_to_non_nullable
              as String,
      dateTime: null == dateTime
          ? _value.dateTime
          : dateTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      rawMessage: null == rawMessage
          ? _value.rawMessage
          : rawMessage // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      isDebit: null == isDebit
          ? _value.isDebit
          : isDebit // ignore: cast_nullable_to_non_nullable
              as bool,
      merchant: freezed == merchant
          ? _value.merchant
          : merchant // ignore: cast_nullable_to_non_nullable
              as String?,
      accountNumber: freezed == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      method: null == method
          ? _value.method
          : method // ignore: cast_nullable_to_non_nullable
              as TransactionMethod,
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
      balance: freezed == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SmsTransactionEntityImplCopyWith<$Res>
    implements $SmsTransactionEntityCopyWith<$Res> {
  factory _$$SmsTransactionEntityImplCopyWith(_$SmsTransactionEntityImpl value,
          $Res Function(_$SmsTransactionEntityImpl) then) =
      __$$SmsTransactionEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String rawMessageId,
      String sender,
      DateTime dateTime,
      String rawMessage,
      double amount,
      bool isDebit,
      String? merchant,
      String? accountNumber,
      TransactionMethod method,
      String? transactionId,
      String? balance});
}

/// @nodoc
class __$$SmsTransactionEntityImplCopyWithImpl<$Res>
    extends _$SmsTransactionEntityCopyWithImpl<$Res, _$SmsTransactionEntityImpl>
    implements _$$SmsTransactionEntityImplCopyWith<$Res> {
  __$$SmsTransactionEntityImplCopyWithImpl(_$SmsTransactionEntityImpl _value,
      $Res Function(_$SmsTransactionEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of SmsTransactionEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rawMessageId = null,
    Object? sender = null,
    Object? dateTime = null,
    Object? rawMessage = null,
    Object? amount = null,
    Object? isDebit = null,
    Object? merchant = freezed,
    Object? accountNumber = freezed,
    Object? method = null,
    Object? transactionId = freezed,
    Object? balance = freezed,
  }) {
    return _then(_$SmsTransactionEntityImpl(
      rawMessageId: null == rawMessageId
          ? _value.rawMessageId
          : rawMessageId // ignore: cast_nullable_to_non_nullable
              as String,
      sender: null == sender
          ? _value.sender
          : sender // ignore: cast_nullable_to_non_nullable
              as String,
      dateTime: null == dateTime
          ? _value.dateTime
          : dateTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      rawMessage: null == rawMessage
          ? _value.rawMessage
          : rawMessage // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      isDebit: null == isDebit
          ? _value.isDebit
          : isDebit // ignore: cast_nullable_to_non_nullable
              as bool,
      merchant: freezed == merchant
          ? _value.merchant
          : merchant // ignore: cast_nullable_to_non_nullable
              as String?,
      accountNumber: freezed == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      method: null == method
          ? _value.method
          : method // ignore: cast_nullable_to_non_nullable
              as TransactionMethod,
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
      balance: freezed == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SmsTransactionEntityImpl implements _SmsTransactionEntity {
  const _$SmsTransactionEntityImpl(
      {required this.rawMessageId,
      required this.sender,
      required this.dateTime,
      required this.rawMessage,
      required this.amount,
      required this.isDebit,
      this.merchant,
      this.accountNumber,
      this.method = TransactionMethod.unknown,
      this.transactionId,
      this.balance});

  factory _$SmsTransactionEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$SmsTransactionEntityImplFromJson(json);

  @override
  final String rawMessageId;
  @override
  final String sender;
  @override
  final DateTime dateTime;
  @override
  final String rawMessage;
  @override
  final double amount;
  @override
  final bool isDebit;
// true for debit/expense, false for credit/income
  @override
  final String? merchant;
  @override
  final String? accountNumber;
  @override
  @JsonKey()
  final TransactionMethod method;
  @override
  final String? transactionId;
  @override
  final String? balance;

  @override
  String toString() {
    return 'SmsTransactionEntity(rawMessageId: $rawMessageId, sender: $sender, dateTime: $dateTime, rawMessage: $rawMessage, amount: $amount, isDebit: $isDebit, merchant: $merchant, accountNumber: $accountNumber, method: $method, transactionId: $transactionId, balance: $balance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SmsTransactionEntityImpl &&
            (identical(other.rawMessageId, rawMessageId) ||
                other.rawMessageId == rawMessageId) &&
            (identical(other.sender, sender) || other.sender == sender) &&
            (identical(other.dateTime, dateTime) ||
                other.dateTime == dateTime) &&
            (identical(other.rawMessage, rawMessage) ||
                other.rawMessage == rawMessage) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.isDebit, isDebit) || other.isDebit == isDebit) &&
            (identical(other.merchant, merchant) ||
                other.merchant == merchant) &&
            (identical(other.accountNumber, accountNumber) ||
                other.accountNumber == accountNumber) &&
            (identical(other.method, method) || other.method == method) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.balance, balance) || other.balance == balance));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      rawMessageId,
      sender,
      dateTime,
      rawMessage,
      amount,
      isDebit,
      merchant,
      accountNumber,
      method,
      transactionId,
      balance);

  /// Create a copy of SmsTransactionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SmsTransactionEntityImplCopyWith<_$SmsTransactionEntityImpl>
      get copyWith =>
          __$$SmsTransactionEntityImplCopyWithImpl<_$SmsTransactionEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SmsTransactionEntityImplToJson(
      this,
    );
  }
}

abstract class _SmsTransactionEntity implements SmsTransactionEntity {
  const factory _SmsTransactionEntity(
      {required final String rawMessageId,
      required final String sender,
      required final DateTime dateTime,
      required final String rawMessage,
      required final double amount,
      required final bool isDebit,
      final String? merchant,
      final String? accountNumber,
      final TransactionMethod method,
      final String? transactionId,
      final String? balance}) = _$SmsTransactionEntityImpl;

  factory _SmsTransactionEntity.fromJson(Map<String, dynamic> json) =
      _$SmsTransactionEntityImpl.fromJson;

  @override
  String get rawMessageId;
  @override
  String get sender;
  @override
  DateTime get dateTime;
  @override
  String get rawMessage;
  @override
  double get amount;
  @override
  bool get isDebit; // true for debit/expense, false for credit/income
  @override
  String? get merchant;
  @override
  String? get accountNumber;
  @override
  TransactionMethod get method;
  @override
  String? get transactionId;
  @override
  String? get balance;

  /// Create a copy of SmsTransactionEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SmsTransactionEntityImplCopyWith<_$SmsTransactionEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
