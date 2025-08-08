import 'dart:convert';
import 'package:crypto/crypto.dart';

class PaymentQRService {
  static const String merchantId = "SCHOOL_VENDING_001";
  static const String merchantName = "School Supply Vending";
  
  /// Generate QR code data for GCash/Maya payment
  static String generateGCashQR(double amount, String transactionId) {
    final qrData = {
      'merchant_id': merchantId,
      'merchant_name': merchantName,
      'amount': amount.toStringAsFixed(2),
      'currency': 'PHP',
      'transaction_id': transactionId,
      'timestamp': DateTime.now().millisecondsSinceEpoch.toString(),
    };
    
    return base64Encode(utf8.encode(json.encode(qrData)));
  }
  
  /// Generate simple payment URL QR
  static String generatePaymentURL(double amount, String transactionId) {
    final baseUrl = "https://your-payment-webhook.com/pay";
    final params = {
      'amount': amount.toStringAsFixed(2),
      'merchant': merchantId,
      'tx_id': transactionId,
    };
    
    final query = params.entries
        .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
        .join('&');
    
    return '$baseUrl?$query';
  }
  
  /// Generate transaction ID
  static String generateTransactionId() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final hash = sha256.convert(utf8.encode('$merchantId$timestamp')).toString();
    return hash.substring(0, 8).toUpperCase();
  }
  
  /// Verify payment status (webhook-based)
  static Future<bool> verifyPayment(String transactionId) async {
    // Implementation depends on your payment verification system
    // This could be a simple HTTP GET to your backend
    try {
      // Simulate verification - replace with actual API call
      await Future.delayed(const Duration(seconds: 2));
      
      // Return payment status
      // In real implementation, check with payment provider
      return DateTime.now().second % 2 == 0; // 50% success rate for demo
    } catch (e) {
      return false;
    }
  }
}
