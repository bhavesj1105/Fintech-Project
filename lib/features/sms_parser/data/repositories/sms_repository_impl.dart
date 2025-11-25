import 'package:finfix/features/sms_parser/data/datasources/sms_datasource.dart';
import 'package:finfix/features/sms_parser/domain/entities/sms_transaction_entity.dart';
import 'package:finfix/features/sms_parser/domain/repositories/sms_repository.dart';

/// Implementation of SMS repository
class SmsRepositoryImpl implements SmsRepository {
  final SmsDataSource _dataSource;

  SmsRepositoryImpl({required SmsDataSource dataSource})
      : _dataSource = dataSource;

  @override
  Future<bool> hasPermission() async {
    return await _dataSource.hasPermission();
  }

  @override
  Future<bool> requestPermission() async {
    return await _dataSource.requestPermission();
  }

  @override
  Future<List<SmsTransactionEntity>> readTransactionSms({
    int daysBack = 90,
  }) async {
    return await _dataSource.readTransactionSms(daysBack: daysBack);
  }

  @override
  Future<int> getUnreadFinancialSmsCount() async {
    return await _dataSource.getUnreadFinancialSmsCount();
  }
}
