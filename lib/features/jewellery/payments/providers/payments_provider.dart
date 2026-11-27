import 'package:flutter/material.dart';
import '../models/payment_model.dart';
import '../services/payments_api_service.dart';

class PaymentsProvider extends ChangeNotifier {
  final PaymentsApiService _apiService;

  bool _isLoading = false;
  List<PaymentRecordModel> _payments = [];

  bool get isLoading => _isLoading;
  List<PaymentRecordModel> get payments => _payments;

  PaymentsProvider({PaymentsApiService? apiService})
      : _apiService = apiService ?? PaymentsApiService() {
    fetchPayments();
  }

  Future<void> fetchPayments() async {
    _isLoading = true;
    notifyListeners();

    try {
      final res = await _apiService.getPayments();
      if (res['success'] == true && res['data'] is List) {
        _payments = (res['data'] as List).map((i) => PaymentRecordModel.fromJson(i)).toList();
      } else {
        _loadFallbackData();
      }
    } catch (_) {
      _loadFallbackData();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _loadFallbackData() {
    _payments = [
      PaymentRecordModel(id: 'pm1', paymentNumber: 'PAY-101', date: '23 Nov 2026', partyName: 'Suresh Kumar', transactionType: 'Customer Receipt', amount: 168900.0, paymentMode: 'UPI'),
      PaymentRecordModel(id: 'pm2', paymentNumber: 'PAY-102', date: '21 Nov 2026', partyName: 'Shree Bullion Traders', transactionType: 'Supplier Payment', amount: 715000.0, paymentMode: 'Bank Transfer'),
    ];
  }
}
