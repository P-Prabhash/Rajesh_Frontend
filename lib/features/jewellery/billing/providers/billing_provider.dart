import 'package:flutter/foundation.dart';
import '../models/invoice_model.dart';
import '../services/billing_api_service.dart';

class BillingProvider extends ChangeNotifier {
  final BillingApiService _apiService;

  bool _isLoading = false;
  String? _errorMessage;

  List<InvoiceModel> _allInvoices = [];

  // Filter & Search States
  String _searchQuery = '';
  String _dateFilter = 'This Month';
  String _invoiceStatusFilter = 'All';
  String _paymentStatusFilter = 'All';
  String _paymentModeFilter = 'All';

  // Pagination States
  int _currentPage = 1;
  int _pageSize = 10;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  String get searchQuery => _searchQuery;
  String get dateFilter => _dateFilter;
  String get invoiceStatusFilter => _invoiceStatusFilter;
  String get paymentStatusFilter => _paymentStatusFilter;
  String get paymentModeFilter => _paymentModeFilter;

  int get currentPage => _currentPage;
  int get pageSize => _pageSize;

  int get totalRecords => filteredInvoices.length;
  int get totalPages => (totalRecords / _pageSize).ceil() == 0 ? 1 : (totalRecords / _pageSize).ceil();

  // Metrics
  int get totalInvoicesCount => _allInvoices.length;

  int get todayInvoicesCount {
    final todayStr = DateTime.now().toIso8601String().substring(0, 10);
    return _allInvoices.where((i) {
      if (i.invoiceDate.isEmpty) return false;
      return i.invoiceDate.contains('Today') ||
          (i.invoiceDate.length >= 10 && i.invoiceDate.substring(0, 10) == todayStr);
    }).length;
  }

  double get totalBillingAmount => _allInvoices.fold(0.0, (sum, i) => sum + i.grandTotal);
  double get pendingAmountTotal => _allInvoices.fold(0.0, (sum, i) => sum + i.balanceAmount);

  List<InvoiceModel> get filteredInvoices {
    return _allInvoices.where((inv) {
      final matchesSearch = _searchQuery.isEmpty ||
          inv.invoiceNumber.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          inv.customerName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          inv.customerMobile.contains(_searchQuery);

      final matchesInvoiceStatus = _invoiceStatusFilter == 'All' ||
          inv.invoiceStatus.toLowerCase() == _invoiceStatusFilter.toLowerCase() ||
          (_invoiceStatusFilter == 'Confirmed' && inv.invoiceStatus.toLowerCase() == 'active');

      final iStatus = inv.paymentStatus.toLowerCase();
      final filterStatus = _paymentStatusFilter.toLowerCase();
      final matchesPaymentStatus = _paymentStatusFilter == 'All' ||
          iStatus == filterStatus ||
          (filterStatus == 'paid' && (iStatus == 'completed' || iStatus == 'paid'));

      final iMode = inv.paymentMode.toLowerCase();
      final filterMode = _paymentModeFilter.toLowerCase();
      final matchesPaymentMode = _paymentModeFilter == 'All' ||
          iMode == filterMode ||
          iMode.contains(filterMode) ||
          filterMode.contains(iMode);

      return matchesSearch && matchesInvoiceStatus && matchesPaymentStatus && matchesPaymentMode;
    }).toList();
  }

  List<InvoiceModel> get paginatedInvoices {
    final filtered = filteredInvoices;
    final startIndex = (_currentPage - 1) * _pageSize;
    if (startIndex >= filtered.length) return [];
    final endIndex = startIndex + _pageSize;
    return filtered.sublist(startIndex, endIndex > filtered.length ? filtered.length : endIndex);
  }

  BillingProvider({BillingApiService? apiService})
      : _apiService = apiService ?? BillingApiService() {
    fetchInvoices();
  }

  Future<void> fetchInvoices() async {
    debugPrint('🧾 [CONSOLE LOG] BillingProvider.fetchInvoices() triggered');
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.getInvoices();
      if (res['success'] == true && res['data'] != null) {
        final payload = res['data'];
        List rawList = [];
        if (payload is List) {
          rawList = payload;
        } else if (payload is Map) {
          if (payload['data'] is List) {
            rawList = payload['data'] as List;
          } else if (payload['invoices'] is List) {
            rawList = payload['invoices'] as List;
          } else if (payload['rows'] is List) {
            rawList = payload['rows'] as List;
          }
        }

        _allInvoices = rawList
            .map((item) => InvoiceModel.fromJson(item as Map<String, dynamic>))
            .toList();
        debugPrint('✅ [CONSOLE LOG] Loaded ${_allInvoices.length} invoices in Billing screen from MySQL');
      }
    } catch (e) {
      debugPrint('❌ [CONSOLE LOG] BillingProvider.fetchInvoices() error: $e');
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    debugPrint('🔍 [CONSOLE LOG] Billing Search Query: "$query"');
    _searchQuery = query;
    _currentPage = 1;
    notifyListeners();
  }

  void setDateFilter(String date) {
    debugPrint('📅 [CONSOLE LOG] Billing Date Filter: "$date"');
    _dateFilter = date;
    _currentPage = 1;
    notifyListeners();
  }

  void setInvoiceStatusFilter(String status) {
    debugPrint('📄 [CONSOLE LOG] Invoice Status Filter: "$status"');
    _invoiceStatusFilter = status;
    _currentPage = 1;
    notifyListeners();
  }

  void setPaymentStatusFilter(String status) {
    debugPrint('💳 [CONSOLE LOG] Billing Payment Status Filter: "$status"');
    _paymentStatusFilter = status;
    _currentPage = 1;
    notifyListeners();
  }

  void setPaymentModeFilter(String mode) {
    debugPrint('💵 [CONSOLE LOG] Billing Payment Mode Filter: "$mode"');
    _paymentModeFilter = mode;
    _currentPage = 1;
    notifyListeners();
  }

  void resetFilters() {
    debugPrint('🔄 [CONSOLE LOG] Billing Filters Reset');
    _searchQuery = '';
    _dateFilter = 'This Month';
    _invoiceStatusFilter = 'All';
    _paymentStatusFilter = 'All';
    _paymentModeFilter = 'All';
    _currentPage = 1;
    notifyListeners();
  }

  void setPage(int page) {
    debugPrint('📑 [CONSOLE LOG] Billing Pagination Page: $page');
    if (page >= 1 && page <= totalPages) {
      _currentPage = page;
      notifyListeners();
    }
  }

  void setPageSize(int size) {
    debugPrint('📏 [CONSOLE LOG] Billing Page Size: $size');
    _pageSize = size;
    _currentPage = 1;
    notifyListeners();
  }

  Future<bool> cancelInvoice(String id) async {
    debugPrint('🗑️ [CONSOLE LOG] BillingProvider.cancelInvoice(ID: $id) triggered');
    try {
      final res = await _apiService.cancelInvoice(id);
      if (res['success'] == true) {
        debugPrint('✅ [CONSOLE LOG] Invoice ID $id cancelled successfully in MySQL');
        await fetchInvoices();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('❌ [CONSOLE LOG] BillingProvider.cancelInvoice() error: $e');
      _errorMessage = e.toString();
      return false;
    }
  }
}
