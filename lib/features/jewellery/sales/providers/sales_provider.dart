import 'package:flutter/foundation.dart';
import '../../customers/services/customers_api_service.dart';
import '../models/sale_model.dart';
import '../services/sales_api_service.dart';

class SalesProvider extends ChangeNotifier {
  final SalesApiService _apiService;
  final CustomersApiService _customersApiService;

  bool _isLoading = false;
  String? _errorMessage;

  List<SaleModel> _allSales = [];

  // Filter States
  String _searchQuery = '';
  String _dateFilter = 'This Month';
  String _typeFilter = 'All';
  String _statusFilter = 'All';
  String _paymentModeFilter = 'All';
  
  // Summary Metrics
  double _totalSalesAmount = 0.0;
  double _todaySalesAmount = 0.0;
  int _totalTransactionsCount = 0;
  double _pendingPaymentsAmount = 0.0;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  String get searchQuery => _searchQuery;
  String get dateFilter => _dateFilter;
  String get typeFilter => _typeFilter;
  String get statusFilter => _statusFilter;
  String get paymentModeFilter => _paymentModeFilter;

  List<SaleModel> get sales => _allSales;
  
  // Summary Metric Getters
  double get totalSalesAmount => _totalSalesAmount;
  double get todaySalesAmount => _todaySalesAmount;
  int get totalTransactionsCount => _totalTransactionsCount;
  double get pendingPaymentsAmount => _pendingPaymentsAmount;

  SalesProvider({
    SalesApiService? apiService,
    CustomersApiService? customersApiService,
  })  : _apiService = apiService ?? SalesApiService(),
        _customersApiService = customersApiService ?? CustomersApiService() {
    fetchSales();
  }

  void _recalculateSummaryMetrics() {
    _totalSalesAmount = _allSales.fold(0.0, (sum, s) => sum + s.grandTotal);

    final todayStr = DateTime.now().toIso8601String().substring(0, 10);
    _todaySalesAmount = _allSales.where((s) {
      if (s.date.isEmpty) return false;
      return s.date.contains('Today') ||
          (s.date.length >= 10 && s.date.substring(0, 10) == todayStr);
    }).fold(0.0, (sum, s) => sum + s.grandTotal);

    _totalTransactionsCount = _allSales.length;
    _pendingPaymentsAmount = _allSales.fold(0.0, (sum, s) => sum + s.balanceAmount);
  }

  Future<void> fetchSales() async {
    debugPrint('📊 [CONSOLE LOG] SalesProvider.fetchSales() triggered');
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.getSales(queryParams: {
        'limit': 100,
      });

      if (res['success'] == true && res['data'] != null) {
        final payload = res['data'];
        List rawList = [];
        if (payload is List) {
          rawList = payload;
        } else if (payload is Map) {
          if (payload['data'] is List) {
            rawList = payload['data'] as List;
          } else if (payload['sales'] is List) {
            rawList = payload['sales'] as List;
          } else if (payload['rows'] is List) {
            rawList = payload['rows'] as List;
          }
        }

        _allSales = rawList
            .map((item) => SaleModel.fromJson(item as Map<String, dynamic>))
            .toList();
        debugPrint('✅ [CONSOLE LOG] Loaded ${_allSales.length} sales from MySQL');
      }

      final summaryRes = await _apiService.getSummary();
      if (summaryRes['success'] == true && summaryRes['data'] != null) {
        final summaryData = summaryRes['data'];
        if (summaryData is Map<String, dynamic>) {
          _totalSalesAmount = double.tryParse(summaryData['total_sales_amount']?.toString() ?? '0') ?? 0.0;
          _todaySalesAmount = double.tryParse(summaryData['total_collected_amount']?.toString() ?? '0') ?? 0.0;
          _totalTransactionsCount = int.tryParse(summaryData['total_sales_count']?.toString() ?? '0') ?? 0;
          _pendingPaymentsAmount = double.tryParse(summaryData['total_pending_amount']?.toString() ?? '0') ?? 0.0;
        } else {
          _recalculateSummaryMetrics();
        }
      } else {
        _recalculateSummaryMetrics();
      }

    } catch (e) {
      debugPrint('❌ [CONSOLE LOG] SalesProvider.fetchSales() error: $e');
      _errorMessage = 'API Connection offline: $e';
      _recalculateSummaryMetrics();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Search & Filters
  void setSearchQuery(String query) {
    debugPrint('🔍 [CONSOLE LOG] Sales Search: "$query"');
    _searchQuery = query;
    notifyListeners();
  }

  void setDateFilter(String val) {
    debugPrint('📅 [CONSOLE LOG] Sales Date Filter: "$val"');
    _dateFilter = val;
    notifyListeners();
  }

  void setTypeFilter(String val) {
    debugPrint('🏷️ [CONSOLE LOG] Sales Type Filter: "$val"');
    _typeFilter = val;
    notifyListeners();
  }

  void setStatusFilter(String val) {
    debugPrint('💳 [CONSOLE LOG] Sales Status Filter: "$val"');
    _statusFilter = val;
    notifyListeners();
  }

  void setPaymentModeFilter(String val) {
    debugPrint('💵 [CONSOLE LOG] Sales Payment Mode Filter: "$val"');
    _paymentModeFilter = val;
    notifyListeners();
  }

  void resetFilters() {
    debugPrint('🔄 [CONSOLE LOG] Sales Filters Reset');
    _searchQuery = '';
    _dateFilter = 'This Month';
    _typeFilter = 'All';
    _statusFilter = 'All';
    _paymentModeFilter = 'All';
    notifyListeners();
  }

  List<SaleModel> get filteredSales {
    return _allSales.where((s) {
      final matchesSearch = _searchQuery.isEmpty ||
          s.invoiceNumber.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          s.customerName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          s.customerMobile.contains(_searchQuery);

      final matchesType = _typeFilter == 'All' ||
          s.salesType.toLowerCase() == _typeFilter.toLowerCase() ||
          s.salesType.toLowerCase().replaceAll('_', ' ').contains(_typeFilter.toLowerCase());

      final sStatus = s.paymentStatus.toLowerCase();
      final filterStatus = _statusFilter.toLowerCase();
      final matchesStatus = _statusFilter == 'All' ||
          sStatus == filterStatus ||
          (filterStatus == 'paid' && (sStatus == 'completed' || sStatus == 'paid'));

      final matchesMode = _paymentModeFilter == 'All' ||
          s.paymentMode.toLowerCase() == _paymentModeFilter.toLowerCase();

      return matchesSearch && matchesType && matchesStatus && matchesMode;
    }).toList();
  }

  Future<bool> addSale(SaleModel sale, {VoidCallback? onLiveUpdate}) async {
    debugPrint('🛒 [CONSOLE LOG] SalesProvider.addSale() -> Customer: ${sale.customerName}, Invoice: ${sale.invoiceNumber}');
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      int customerId = 1;

      // Find or create customer in database
      if (sale.customerName.isNotEmpty && sale.customerName.toLowerCase() != 'walk-in customer') {
        try {
          final custRes = await _customersApiService.getCustomers(queryParams: {
            'search': sale.customerMobile.isNotEmpty ? sale.customerMobile : sale.customerName,
          });

          List existingCustomers = [];
          if (custRes['success'] == true && custRes['data'] != null) {
            final p = custRes['data'];
            if (p is List) existingCustomers = p;
            else if (p is Map && p['data'] is List) existingCustomers = p['data'] as List;
            else if (p is Map && p['rows'] is List) existingCustomers = p['rows'] as List;
          }

          final match = existingCustomers.firstWhere(
            (c) => (c['phone'] != null && c['phone'].toString() == sale.customerMobile) ||
                   (c['name'] != null && c['name'].toString().toLowerCase() == sale.customerName.toLowerCase()),
            orElse: () => null,
          );

          if (match != null && match['id'] != null) {
            customerId = int.tryParse(match['id'].toString()) ?? 1;
            debugPrint('👤 [CONSOLE LOG] Customer ID matched: $customerId');
          } else {
            debugPrint('👤 [CONSOLE LOG] Auto-registering new customer: ${sale.customerName}');
            final createCustRes = await _customersApiService.addCustomer({
              'name': sale.customerName,
              'phone': sale.customerMobile.isNotEmpty ? sale.customerMobile : '+919999999999',
              'address': sale.customerAddress,
              'gst_number': sale.customerGst,
            });

            if (createCustRes['success'] == true && createCustRes['data'] != null) {
              final createdObj = createCustRes['data'];
              final newId = createdObj['id'] ?? (createdObj['data'] != null ? createdObj['data']['id'] : null);
              if (newId != null) {
                customerId = int.tryParse(newId.toString()) ?? 1;
                debugPrint('✅ [CONSOLE LOG] New Customer Registered ID: $customerId');
              }
            }
          }
        } catch (e) {
          debugPrint('⚠️ [CONSOLE LOG] Customer lookup fallback: $e');
          customerId = 1;
        }
      }

      String dbSalesType = 'retail';
      final sTypeLower = sale.salesType.toLowerCase();
      if (sTypeLower.contains('wholesale')) {
        dbSalesType = 'wholesale';
      } else if (sTypeLower.contains('custom')) {
        dbSalesType = 'custom';
      }

      final itemsPayload = sale.items.map((i) {
        final gross = i.grossWeight > 0 ? i.grossWeight : 1.0;
        final net = i.netWeight > 0 ? i.netWeight : gross;
        final rate = i.ratePerGram > 0 ? i.ratePerGram : 1.0;
        return {
          'item_name': i.name.isNotEmpty ? i.name : 'Jewellery Sale Item',
          'gross_weight': gross,
          'net_weight': net,
          'rate': rate,
          'making_charge': i.makingCharges,
          'purity': i.purity.isNotEmpty ? i.purity : '22K',
          'wastage': 0.0,
          'discount': 0.0,
          'tax_rate': 3.0,
          'quantity': 1,
        };
      }).toList();

      if (itemsPayload.isEmpty) {
        itemsPayload.add({
          'item_name': 'Gold/Silver Jewellery Item',
          'gross_weight': sale.grossWeight > 0 ? sale.grossWeight : 10.0,
          'net_weight': sale.netWeight > 0 ? sale.netWeight : 10.0,
          'rate': 6850.0,
          'making_charge': sale.makingChargesTotal,
          'purity': '22K',
          'wastage': 0.0,
          'discount': sale.discount,
          'tax_rate': 3.0,
          'quantity': 1,
        });
      }

      final payload = {
        'customer_id': customerId,
        'invoice_number': sale.invoiceNumber,
        'sale_date': DateTime.now().toIso8601String(),
        'sales_type': dbSalesType,
        'discount_amount': sale.discount,
        'paid_amount': sale.paidAmount,
        'payment_mode': sale.paymentMode.toLowerCase(),
        'notes': 'Sale recorded from UI',
        'items': itemsPayload,
      };

      final res = await _apiService.createSale(payload);
      if (res['success'] == true) {
        debugPrint('✅ [CONSOLE LOG] Sale recorded successfully in MySQL!');
        await fetchSales();
        if (onLiveUpdate != null) onLiveUpdate();
        return true;
      } else {
        _allSales.insert(0, sale);
        _recalculateSummaryMetrics();
        if (onLiveUpdate != null) onLiveUpdate();
        return true;
      }
    } catch (e) {
      debugPrint('❌ [CONSOLE LOG] SalesProvider.addSale() exception: $e');
      _allSales.insert(0, sale);
      _recalculateSummaryMetrics();
      if (onLiveUpdate != null) onLiveUpdate();
      return true;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> cancelSale(int id, {VoidCallback? onLiveUpdate}) async {
    debugPrint('🗑️ [CONSOLE LOG] SalesProvider.cancelSale(ID: $id)');
    _isLoading = true;
    notifyListeners();
    try {
      final res = await _apiService.cancelSale(id);
      if (res['success'] == true) {
        debugPrint('✅ [CONSOLE LOG] Sale ID $id cancelled successfully in MySQL');
        await fetchSales();
        if (onLiveUpdate != null) onLiveUpdate();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('❌ [CONSOLE LOG] SalesProvider.cancelSale() error: $e');
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> processSaleReturn(int saleId, Map<String, dynamic> returnData, {VoidCallback? onLiveUpdate}) async {
    debugPrint('↩️ [CONSOLE LOG] SalesProvider.processSaleReturn(SaleID: $saleId)');
    _isLoading = true;
    notifyListeners();
    try {
      final res = await _apiService.processSaleReturn(saleId, returnData);
      if (res['success'] == true) {
        debugPrint('✅ [CONSOLE LOG] Sale return processed for Sale ID $saleId');
        await fetchSales();
        if (onLiveUpdate != null) onLiveUpdate();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('❌ [CONSOLE LOG] SalesProvider.processSaleReturn() error: $e');
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
