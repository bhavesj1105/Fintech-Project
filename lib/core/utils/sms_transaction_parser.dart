import 'package:finfix/features/sms_parser/domain/entities/sms_transaction_entity.dart';

/// Utility class for parsing Indian bank and UPI transaction SMS messages
class SmsTransactionParser {
  // Common Indian bank sender IDs
  static final List<String> bankSenderIds = [
    'HDFCBK',
    'ICICIB',
    'SBIINB',
    'SBIUPI',
    'AXISBK',
    'KOTAKB',
    'PNBSMS',
    'BOISMS',
    'CBSSBI',
    'UNIONI',
    'IDFCFB',
    'YESBNK',
    'RBLBNK',
    'SCBANK',
    'CITIBK',
    'HSBCBK',
    'DEUTSC',
  ];

  // UPI app sender IDs
  static final List<String> upiSenderIds = [
    'GPAY',
    'PHONEPE',
    'PAYTM',
    'PAYTMB',
    'BHIM',
    'AMAZNP',
    'WHATSAP',
    'AMAZONP',
  ];

  // Combined list of financial sender IDs
  static List<String> get allFinancialSenderIds =>
      [...bankSenderIds, ...upiSenderIds];

  /// Check if sender ID is a financial institution
  static bool isFinancialSender(String sender) {
    final upperSender = sender.toUpperCase();
    return allFinancialSenderIds
        .any((id) => upperSender.contains(id.toUpperCase()));
  }

  /// Parse SMS message to extract transaction details
  static SmsTransactionEntity? parseTransaction({
    required String messageId,
    required String sender,
    required String body,
    required DateTime date,
  }) {
    // Check if it's a financial sender
    if (!isFinancialSender(sender)) {
      return null;
    }

    // Extract amount
    final amount = _extractAmount(body);
    if (amount == null) {
      return null;
    }

    // Determine if debit or credit
    final isDebit = _isDebitTransaction(body);

    // Extract merchant/payee name
    final merchant = _extractMerchant(body);

    // Determine transaction method
    final method = _determineTransactionMethod(body);

    // Extract transaction ID
    final transactionId = _extractTransactionId(body);

    // Extract account number
    final accountNumber = _extractAccountNumber(body);

    // Extract balance
    final balance = _extractBalance(body);

    return SmsTransactionEntity(
      rawMessageId: messageId,
      sender: sender,
      dateTime: date,
      rawMessage: body,
      amount: amount,
      isDebit: isDebit,
      merchant: merchant,
      accountNumber: accountNumber,
      method: method,
      transactionId: transactionId,
      balance: balance,
    );
  }

  /// Extract amount from message
  static double? _extractAmount(String message) {
    // Patterns for Indian currency (₹ or Rs or INR)
    final patterns = [
      // ₹1,234.56 or ₹1234.56 or ₹1,234
      RegExp(r'[₹Rs\.]*\s*(?:Rs\.?|INR)?\s*([\d,]+\.?\d*)', caseSensitive: false),
      // Amount: 1234.56 or Amount 1234.56
      RegExp(r'(?:amount|amt|rs|inr)[:\s]*(?:Rs\.?|INR)?\s*([\d,]+\.?\d*)', caseSensitive: false),
      // Debited/Credited for Rs. 1234
      RegExp(r'(?:debited|credited|paid|received|sent)\s+(?:for|of|by|with)?\s*(?:Rs\.?|INR)?\s*([\d,]+\.?\d*)', caseSensitive: false),
    ];

    for (final pattern in patterns) {
      final match = pattern.firstMatch(message);
      if (match != null && match.groupCount >= 1) {
        final amountStr = match.group(1)?.replaceAll(',', '');
        if (amountStr != null) {
          final amount = double.tryParse(amountStr);
          if (amount != null && amount > 0) {
            return amount;
          }
        }
      }
    }

    return null;
  }

  /// Determine if transaction is debit or credit
  static bool _isDebitTransaction(String message) {
    final lowerMessage = message.toLowerCase();

    // Debit keywords
    final debitKeywords = [
      'debited',
      'deducted',
      'spent',
      'paid',
      'withdrawn',
      'purchase',
      'sent to',
      'transferred to',
      'payment of',
    ];

    // Credit keywords
    final creditKeywords = [
      'credited',
      'received',
      'deposited',
      'refund',
      'cashback',
      'reward',
      'received from',
    ];

    // Check debit keywords first
    for (final keyword in debitKeywords) {
      if (lowerMessage.contains(keyword)) {
        return true;
      }
    }

    // Check credit keywords
    for (final keyword in creditKeywords) {
      if (lowerMessage.contains(keyword)) {
        return false;
      }
    }

    // Default to debit if unclear
    return true;
  }

  /// Extract merchant/payee name
  static String? _extractMerchant(String message) {
    final patterns = [
      // "to <merchant>" or "at <merchant>"
      RegExp(r'(?:to|at)\s+([A-Z][A-Za-z0-9\s&\-\.]{2,30})', caseSensitive: false),
      // "paid to <merchant>" or "sent to <merchant>"
      RegExp(r'(?:paid|sent)\s+to\s+([A-Z][A-Za-z0-9\s&\-\.]{2,30})', caseSensitive: false),
      // "from <merchant>" (for credits)
      RegExp(r'from\s+([A-Z][A-Za-z0-9\s&\-\.]{2,30})', caseSensitive: false),
      // "merchant: <name>" or "merchant <name>"
      RegExp(r'merchant[:\s]+([A-Z][A-Za-z0-9\s&\-\.]{2,30})', caseSensitive: false),
      // VPA pattern: name@bank
      RegExp(r'(?:to|from)\s+([\w\.]+@[\w]+)', caseSensitive: false),
    ];

    for (final pattern in patterns) {
      final match = pattern.firstMatch(message);
      if (match != null && match.groupCount >= 1) {
        var merchant = match.group(1)?.trim();
        if (merchant != null && merchant.length > 2) {
          // Clean up merchant name
          merchant = merchant
              .replaceAll(RegExp(r'\s+'), ' ')
              .replaceAll(RegExp(r'\.$'), '');
          return merchant;
        }
      }
    }

    return null;
  }

  /// Determine transaction method
  static TransactionMethod _determineTransactionMethod(String message) {
    final lowerMessage = message.toLowerCase();

    if (lowerMessage.contains('upi') ||
        lowerMessage.contains('vpa') ||
        lowerMessage.contains('@')) {
      return TransactionMethod.upi;
    }

    if (lowerMessage.contains('card') ||
        lowerMessage.contains('pos') ||
        lowerMessage.contains('swipe') ||
        lowerMessage.contains('contactless')) {
      return TransactionMethod.card;
    }

    if (lowerMessage.contains('atm') || lowerMessage.contains('cash withdrawal')) {
      return TransactionMethod.atm;
    }

    if (lowerMessage.contains('netbanking') ||
        lowerMessage.contains('net banking') ||
        lowerMessage.contains('online transfer')) {
      return TransactionMethod.netbanking;
    }

    if (lowerMessage.contains('imps')) {
      return TransactionMethod.imps;
    }

    if (lowerMessage.contains('neft')) {
      return TransactionMethod.neft;
    }

    if (lowerMessage.contains('rtgs')) {
      return TransactionMethod.rtgs;
    }

    return TransactionMethod.unknown;
  }

  /// Extract transaction ID
  static String? _extractTransactionId(String message) {
    final patterns = [
      // UPI Ref/Txn ID: 123456789012
      RegExp(r'(?:ref|txn|utr|rrn)[:\s#]*([A-Z0-9]{10,20})', caseSensitive: false),
      // Transaction ID: 123456789012
      RegExp(r'transaction\s+id[:\s]*([A-Z0-9]{10,20})', caseSensitive: false),
    ];

    for (final pattern in patterns) {
      final match = pattern.firstMatch(message);
      if (match != null && match.groupCount >= 1) {
        return match.group(1)?.trim();
      }
    }

    return null;
  }

  /// Extract account number (last 4 digits)
  static String? _extractAccountNumber(String message) {
    final patterns = [
      // A/c XX1234 or A/C XX1234
      RegExp(r'a[/]c\s+[xX*]{2,}(\d{4})', caseSensitive: false),
      // Account ending 1234
      RegExp(r'(?:account|a\/c).*?ending.*?(\d{4})', caseSensitive: false),
      // Card XX1234
      RegExp(r'card\s+[xX*]{2,}(\d{4})', caseSensitive: false),
    ];

    for (final pattern in patterns) {
      final match = pattern.firstMatch(message);
      if (match != null && match.groupCount >= 1) {
        return match.group(1);
      }
    }

    return null;
  }

  /// Extract balance
  static String? _extractBalance(String message) {
    final patterns = [
      // Available balance: Rs. 1234.56 or Avl Bal: 1234
      RegExp(
        r'(?:available\s+balance|avl\s+bal|balance)[:\s]*(?:Rs\.?|INR)?\s*([\d,]+\.?\d*)',
        caseSensitive: false,
      ),
    ];

    for (final pattern in patterns) {
      final match = pattern.firstMatch(message);
      if (match != null && match.groupCount >= 1) {
        final balanceStr = match.group(1)?.replaceAll(',', '');
        if (balanceStr != null) {
          final balance = double.tryParse(balanceStr);
          if (balance != null && balance >= 0) {
            return '₹${balance.toStringAsFixed(2)}';
          }
        }
      }
    }

    return null;
  }
}
