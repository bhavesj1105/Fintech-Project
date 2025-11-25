# Android SMS Reader & Parser - Documentation

## Overview

This module enables FinFix to automatically import transactions by reading and parsing SMS messages from Indian banks and UPI apps on Android devices.

## Features

- ✅ **Automatic SMS Reading**: Reads SMS from the last 90 days (configurable)
- ✅ **Permission Handling**: Requests READ_SMS permission with proper UI
- ✅ **Smart Filtering**: Only processes messages from recognized banks/UPI apps
- ✅ **Intelligent Parsing**: Extracts transaction details using regex patterns
- ✅ **Multiple Transaction Methods**: UPI, Card, ATM, Net Banking, IMPS, NEFT, RTGS
- ✅ **Clean Architecture**: Follows domain-driven design principles

## Supported Financial Institutions

### Banks
- HDFC Bank (HDFCBK)
- ICICI Bank (ICICIB)
- State Bank of India (SBIINB, SBIUPI)
- Axis Bank (AXISBK)
- Kotak Mahindra Bank (KOTAKB)
- Punjab National Bank (PNBSMS)
- Bank of India (BOISMS)
- Union Bank (UNIONI)
- IDFC First Bank (IDFCFB)
- Yes Bank (YESBNK)
- RBL Bank (RBLBNK)
- Standard Chartered (SCBANK)
- Citibank (CITIBK)
- HSBC (HSBCBK)
- Deutsche Bank (DEUTSC)

### UPI Apps
- Google Pay (GPAY)
- PhonePe (PHONEPE)
- Paytm (PAYTM, PAYTMB)
- BHIM
- Amazon Pay (AMAZNP, AMAZONP)
- WhatsApp Pay (WHATSAP)

## Architecture

```
lib/features/sms_parser/
├── domain/
│   ├── entities/
│   │   └── sms_transaction_entity.dart    # Transaction model
│   └── repositories/
│       └── sms_repository.dart            # Repository interface
├── data/
│   ├── datasources/
│   │   └── sms_datasource.dart            # SMS reading logic
│   └── repositories/
│       └── sms_repository_impl.dart       # Repository implementation
└── presentation/
    ├── providers/
    │   └── sms_providers.dart             # Riverpod providers
    └── screens/
        └── sms_import_screen.dart         # UI screen

lib/core/utils/
└── sms_transaction_parser.dart            # Parsing utility
```

## Usage

### 1. Navigate to SMS Import Screen

From the home screen, tap the SMS floating action button:

```dart
Navigator.of(context).pushNamed('/sms-import');
```

### 2. Grant Permission

The app will request SMS permission if not already granted. Users see a clear explanation of why the permission is needed.

### 3. Scan Transactions

Select time period (7, 30, 60, or 90 days) and tap "Scan" to load transactions.

### 4. Review & Import

Review parsed transactions and import them to your account.

## API Reference

### SmsTransactionParser

Main utility class for parsing SMS messages.

```dart
// Check if sender is a financial institution
bool isFinancialSender(String sender)

// Parse SMS message to extract transaction
SmsTransactionEntity? parseTransaction({
  required String messageId,
  required String sender,
  required String body,
  required DateTime date,
})
```

### SmsDataSource

Data source for reading SMS messages.

```dart
// Check permission status
Future<bool> hasPermission()

// Request SMS permission
Future<bool> requestPermission()

// Read SMS messages
Future<List<SmsMessage>> readSms({int daysBack = 90})

// Read and parse transaction SMS
Future<List<SmsTransactionEntity>> readTransactionSms({int daysBack = 90})
```

### Riverpod Providers

```dart
// Permission status
final smsPermissionStatusProvider = FutureProvider<bool>

// SMS controller
final smsControllerProvider = Provider<SmsController>

// Transactions state
final smsTransactionsProvider = StateNotifierProvider<...>
```

## SMS Parsing Examples

### Example 1: HDFC Debit Card

**SMS:**
```
Rs.1,234.50 debited from A/C XX1234 on 24-Nov-25 at AMAZON INDIA for Card XX5678. 
Avl Bal: Rs.45,678.90. UPI Ref No 123456789012
```

**Parsed:**
- Amount: 1234.50
- Type: Debit
- Merchant: AMAZON INDIA
- Method: Card
- Account: 1234
- Transaction ID: 123456789012
- Balance: ₹45,678.90

### Example 2: UPI Credit

**SMS:**
```
Rs.500 credited to A/C XX9876 on 24-Nov-25 by UPI from john@paytm. 
UPI Ref No 987654321098. Avl Bal: Rs.12,345.67
```

**Parsed:**
- Amount: 500.00
- Type: Credit
- Merchant: john@paytm
- Method: UPI
- Account: 9876
- Transaction ID: 987654321098
- Balance: ₹12,345.67

### Example 3: Net Banking

**SMS:**
```
Your A/C XX4567 debited with INR 2500.00 on 24-NOV-25 towards 
ELECTRICITY BILL payment via NetBanking. Txn ID: TXN123456789
```

**Parsed:**
- Amount: 2500.00
- Type: Debit
- Merchant: ELECTRICITY BILL
- Method: Net Banking
- Account: 4567
- Transaction ID: TXN123456789

## Regex Patterns

### Amount Extraction

```dart
// ₹1,234.56 or Rs. 1234.56 or INR 1234
RegExp(r'[₹Rs\.]*\s*(?:Rs\.?|INR)?\s*([\d,]+\.?\d*)')

// Amount: 1234.56
RegExp(r'(?:amount|amt|rs|inr)[:\s]*(?:Rs\.?|INR)?\s*([\d,]+\.?\d*)')

// Debited/Credited for Rs. 1234
RegExp(r'(?:debited|credited|paid|received|sent)\s+(?:for|of|by|with)?\s*(?:Rs\.?|INR)?\s*([\d,]+\.?\d*)')
```

### Merchant Extraction

```dart
// "to MERCHANT" or "at MERCHANT"
RegExp(r'(?:to|at)\s+([A-Z][A-Za-z0-9\s&\-\.]{2,30})')

// "from MERCHANT" (for credits)
RegExp(r'from\s+([A-Z][A-Za-z0-9\s&\-\.]{2,30})')

// VPA pattern: name@bank
RegExp(r'(?:to|from)\s+([\w\.]+@[\w]+)')
```

### Transaction Method Detection

```dart
// UPI: Contains 'upi', 'vpa', or '@'
// Card: Contains 'card', 'pos', 'swipe'
// ATM: Contains 'atm', 'cash withdrawal'
// Net Banking: Contains 'netbanking', 'net banking'
// IMPS/NEFT/RTGS: Contains respective keyword
```

## Android Configuration

### AndroidManifest.xml

```xml
<uses-permission android:name="android.permission.READ_SMS"/>
<uses-permission android:name="android.permission.RECEIVE_SMS"/>
```

### build.gradle

```gradle
android {
    defaultConfig {
        minSdkVersion 23  // Required for SMS reading
    }
}
```

## Privacy & Security

- ✅ Only reads messages from recognized financial senders
- ✅ All data stays on device (not sent to cloud)
- ✅ Clear permission explanation to users
- ✅ User can revoke permission anytime
- ✅ No access to personal/non-financial messages

## Testing

### Manual Testing

1. Send test SMS from a bank sender ID
2. Open SMS Import screen
3. Grant permission
4. Scan transactions
5. Verify parsed data

### Test SMS Examples

```
// Test Debit
HDFCBK: Rs.500 debited from A/C XX1234 on 24-Nov-25 for SWIGGY. Avl Bal: Rs.10000

// Test Credit
ICICIB: Rs.1000 credited to A/C XX5678 on 24-Nov-25 from salary. Ref: SAL12345

// Test UPI
GPAY: You sent Rs.299 to merchant@paytm on 24-Nov-25. UPI Ref: 123456789012
```

## Limitations

- Android only (iOS doesn't allow SMS reading)
- Requires Android 6.0+ (API level 23+)
- May not parse all SMS formats (edge cases)
- Depends on consistent SMS formats from banks

## Future Enhancements

- [ ] Add more bank sender IDs
- [ ] Improve regex patterns for edge cases
- [ ] Add SMS format learning (ML-based)
- [ ] Support for credit card bills
- [ ] Support for EMI deductions
- [ ] Export parsed transactions
- [ ] Duplicate detection
- [ ] Category auto-assignment
- [ ] Real-time SMS monitoring

## Troubleshooting

### Permission Denied
- Check Android settings > Apps > FinFix > Permissions
- Ensure SMS permission is granted
- Try requesting permission again

### No Transactions Found
- Check if sender ID is in supported list
- Try longer time period (90 days)
- Verify SMS inbox has bank messages

### Parsing Errors
- Check SMS format in raw message
- Report new formats for pattern updates
- Some SMS may not follow standard formats

## Contributing

To add support for new banks:

1. Add sender ID to `SmsTransactionParser.bankSenderIds`
2. Test with sample SMS
3. Update documentation

To improve parsing:

1. Add new regex pattern to parser
2. Test with various SMS formats
3. Handle edge cases

## License

Part of FinFix - Financial Management App
