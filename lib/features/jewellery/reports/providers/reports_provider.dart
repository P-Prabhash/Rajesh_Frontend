import 'package:flutter/foundation.dart';
import '../models/report_model.dart';
import '../services/reports_api_service.dart';

class ReportsProvider extends ChangeNotifier {
  final ReportsApiService _apiService;

  bool _isLoading = false;
  String? _errorMessage;

  ReportSummaryModel _summary = ReportSummaryModel();
  List<ReportItemModel> _reportItems = [];

  // Active Selected Category & Report
  String _selectedCategory = 'Sales'; // Sales, Purchase, Inventory, Customer, Supplier, Financial, Billing
  String _selectedReport = 'Daily Sales Report';

  // Filter States
  String _fromDate = '01 Nov 2026';
  String _toDate = '23 Nov 2026';
  String _typeFilter = 'All';
  String _partyFilter = 'All';
  String _metalFilter = 'All';
  String _paymentModeFilter = 'All';
  String _statusFilter = 'All';
  String _searchQuery = '';

  // Pagination & Sorting States
  int _currentPage = 1;
  int _pageSize = 10;
  String _sortColumn = 'date';
  bool _sortAscending = false;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  ReportSummaryModel get summary => _summary;
  String get selectedCategory => _selectedCategory;
  String get selectedReport => _selectedReport;

  String get fromDate => _fromDate;
  String get toDate => _toDate;
  String get typeFilter => _typeFilter;
  String get partyFilter => _partyFilter;
  String get metalFilter => _metalFilter;
  String get paymentModeFilter => _paymentModeFilter;
  String get statusFilter => _statusFilter;
  String get searchQuery => _searchQuery;

  int get currentPage => _currentPage;
  int get pageSize => _pageSize;
  String get sortColumn => _sortColumn;
  bool get sortAscending => _sortAscending;

  int get totalRecords => filteredReportItems.length;
  int get totalPages => (totalRecords / _pageSize).ceil() == 0 ? 1 : (totalRecords / _pageSize).ceil();

  double get filteredTotalAmount => filteredReportItems.fold(0.0, (sum, i) => sum + i.totalAmount);
  double get filteredTotalWeight => filteredReportItems.fold(0.0, (sum, i) => sum + i.weightGrams);

  List<ReportItemModel> get filteredReportItems {
    return _reportItems.where((i) {
      final matchesSearch = _searchQuery.isEmpty ||
          i.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          i.code.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          i.partyName.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesType = _typeFilter == 'All' || i.type.toLowerCase() == _typeFilter.toLowerCase();
      final matchesParty = _partyFilter == 'All' || i.partyName.toLowerCase() == _partyFilter.toLowerCase();
      final matchesMetal = _metalFilter == 'All' || i.metalType.toLowerCase() == _metalFilter.toLowerCase();
      final matchesMode = _paymentModeFilter == 'All' || i.category.toLowerCase() == _paymentModeFilter.toLowerCase();
      final matchesStatus = _statusFilter == 'All' || i.paymentStatus.toLowerCase() == _statusFilter.toLowerCase();

      return matchesSearch && matchesType && matchesParty && matchesMetal && matchesMode && matchesStatus;
    }).toList();
  }

  List<ReportItemModel> get paginatedReportItems {
    final filtered = filteredReportItems;
    filtered.sort((a, b) {
      int comp = 0;
      if (_sortColumn == 'date') {
        comp = a.date.compareTo(b.date);
      } else if (_sortColumn == 'code') {
        comp = a.code.compareTo(b.code);
      } else if (_sortColumn == 'amount') {
        comp = a.totalAmount.compareTo(b.totalAmount);
      } else if (_sortColumn == 'weight') {
        comp = a.weightGrams.compareTo(b.weightGrams);
      } else {
        comp = a.title.compareTo(b.title);
      }
      return _sortAscending ? comp : -comp;
    });

    final startIndex = (_currentPage - 1) * _pageSize;
    if (startIndex >= filtered.length) return [];
    final endIndex = startIndex + _pageSize;
    return filtered.sublist(startIndex, endIndex > filtered.length ? filtered.length : endIndex);
  }

  ReportsProvider({ReportsApiService? apiService})
      : _apiService = apiService ?? ReportsApiService() {
    fetchReportsSummary();
    fetchReportData();
  }

  Future<void> fetchReportsSummary() async {
    debugPrint('📊 [CONSOLE LOG] ReportsProvider.fetchReportsSummary() triggered');
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.getReportsSummary();
      if (res['success'] == true && res['data'] != null) {
        final payload = res['data'];
        final data = payload['data'] ?? payload;
        if (data is Map<String, dynamic>) {
          _summary = ReportSummaryModel.fromJson(data);
          debugPrint('✅ [CONSOLE LOG] Loaded Reports Summary: Sales ₹${_summary.totalSales}, Purchases ₹${_summary.totalPurchases}');
        }
      }
    } catch (e) {
      debugPrint('❌ [CONSOLE LOG] fetchReportsSummary error: $e');
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchReportData() async {
    debugPrint('📈 [CONSOLE LOG] ReportsProvider.fetchReportData() -> Category: $_selectedCategory, Report: $_selectedReport');
    _isLoading = true;
    notifyListeners();

    try {
      String endpoint = 'daily-sales';
      final reportLower = _selectedReport.toLowerCase();
      final catLower = _selectedCategory.toLowerCase();

      if (reportLower.contains('weekly')) {
        endpoint = 'weekly-sales';
      } else if (reportLower.contains('monthly')) {
        endpoint = 'monthly-sales';
      } else if (reportLower.contains('purchase') || catLower == 'purchase') {
        endpoint = 'purchases';
      } else if (reportLower.contains('profit') || reportLower.contains('loss') || catLower == 'financial') {
        endpoint = 'profit-loss';
      } else if (reportLower.contains('customer') || catLower == 'customer') {
        endpoint = 'customer-transactions';
      } else if (reportLower.contains('supplier') || catLower == 'supplier') {
        endpoint = 'supplier-transactions';
      } else if (reportLower.contains('movement') || reportLower.contains('stock movement')) {
        endpoint = 'stock-movement';
      } else if (catLower == 'billing') {
        endpoint = '../billing/invoices';
      }

      final res = await _apiService.getReportData(endpoint, queryParams: {
        'from': _fromDate,
        'to': _toDate,
      });

      if (res['success'] == true && res['data'] != null) {
        final payload = res['data'];
        dynamic data = payload['data'] ?? payload;

        if (data is Map<String, dynamic>) {
          if (data['transactions'] is List) {
            _reportItems = (data['transactions'] as List)
                .map((i) => ReportItemModel.fromJson(i as Map<String, dynamic>))
                .toList();
          } else if (endpoint == 'profit-loss') {
            _reportItems = [
              ReportItemModel(
                id: 'pl-1',
                date: 'Current Period',
                code: 'REV-001',
                title: 'Gross Sales Revenue',
                category: 'Financial',
                type: 'Revenue',
                partyName: 'Sales Income',
                metalType: 'MIXED',
                weightGrams: 0.0,
                subtotal: double.tryParse(data['revenue']?['grossRevenue']?.toString() ?? '0') ?? 0.0,
                tax: double.tryParse(data['taxCollected']?.toString() ?? '0') ?? 0.0,
                totalAmount: double.tryParse(data['revenue']?['grossRevenue']?.toString() ?? '0') ?? 0.0,
                paymentStatus: 'Completed',
              ),
              ReportItemModel(
                id: 'pl-2',
                date: 'Current Period',
                code: 'COGS-002',
                title: 'Cost of Goods Sold (COGS)',
                category: 'Financial',
                type: 'Expense',
                partyName: 'Purchase Cost',
                metalType: 'MIXED',
                weightGrams: 0.0,
                subtotal: double.tryParse(data['costOfGoodsSold']?.toString() ?? '0') ?? 0.0,
                tax: 0.0,
                totalAmount: double.tryParse(data['costOfGoodsSold']?.toString() ?? '0') ?? 0.0,
                paymentStatus: 'Completed',
              ),
              ReportItemModel(
                id: 'pl-3',
                date: 'Current Period',
                code: 'PROF-003',
                title: 'Gross Operating Profit',
                category: 'Financial',
                type: 'Profit',
                partyName: 'Gross Margin',
                metalType: 'MIXED',
                weightGrams: 0.0,
                subtotal: double.tryParse(data['grossProfit']?.toString() ?? '0') ?? 0.0,
                tax: 0.0,
                totalAmount: double.tryParse(data['grossProfit']?.toString() ?? '0') ?? 0.0,
                paymentStatus: 'Completed',
              ),
              ReportItemModel(
                id: 'pl-4',
                date: 'Current Period',
                code: 'NET-004',
                title: 'Net Operating Profit',
                category: 'Financial',
                type: 'Net Income',
                partyName: 'Net Profit',
                metalType: 'MIXED',
                weightGrams: 0.0,
                subtotal: double.tryParse(data['netOperatingProfit']?.toString() ?? '0') ?? 0.0,
                tax: 0.0,
                totalAmount: double.tryParse(data['netOperatingProfit']?.toString() ?? '0') ?? 0.0,
                paymentStatus: 'Completed',
              ),
            ];
          } else if (data['rows'] is List) {
            _reportItems = (data['rows'] as List)
                .map((i) => ReportItemModel.fromJson(i as Map<String, dynamic>))
                .toList();
          }
        } else if (data is List) {
          _reportItems = data
              .map((i) => ReportItemModel.fromJson(i as Map<String, dynamic>))
              .toList();
        }
        debugPrint('✅ [CONSOLE LOG] Loaded ${_reportItems.length} statement rows for $_selectedReport from endpoint /reports/$endpoint');
      }
    } catch (e) {
      debugPrint('❌ [CONSOLE LOG] fetchReportData error: $e');
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSelectedCategory(String category) {
    debugPrint('📂 [CONSOLE LOG] Selected Report Category: "$category"');
    _selectedCategory = category;
    _currentPage = 1;
    fetchReportData();
  }

  void setSelectedReport(String report) {
    debugPrint('📄 [CONSOLE LOG] Selected Specific Report: "$report"');
    _selectedReport = report;
    _currentPage = 1;
    fetchReportData();
  }

  void setDateRange(String from, String to) {
    debugPrint('📅 [CONSOLE LOG] Report Date Range: From "$from" To "$to"');
    _fromDate = from;
    _toDate = to;
    _currentPage = 1;
    fetchReportData();
  }

  void setSearchQuery(String query) {
    debugPrint('🔍 [CONSOLE LOG] Report Search Query: "$query"');
    _searchQuery = query;
    _currentPage = 1;
    notifyListeners();
  }

  void setTypeFilter(String val) {
    _typeFilter = val;
    _currentPage = 1;
    notifyListeners();
  }

  void setPartyFilter(String val) {
    _partyFilter = val;
    _currentPage = 1;
    notifyListeners();
  }

  void setMetalFilter(String val) {
    _metalFilter = val;
    _currentPage = 1;
    notifyListeners();
  }

  void setPaymentModeFilter(String val) {
    _paymentModeFilter = val;
    _currentPage = 1;
    notifyListeners();
  }

  void setStatusFilter(String val) {
    _statusFilter = val;
    _currentPage = 1;
    notifyListeners();
  }

  void resetFilters() {
    debugPrint('🔄 [CONSOLE LOG] Report Filters Reset');
    _fromDate = '01 Nov 2026';
    _toDate = '23 Nov 2026';
    _typeFilter = 'All';
    _partyFilter = 'All';
    _metalFilter = 'All';
    _paymentModeFilter = 'All';
    _statusFilter = 'All';
    _searchQuery = '';
    _currentPage = 1;
    fetchReportData();
  }

  void setPage(int page) {
    debugPrint('📑 [CONSOLE LOG] Report Page: $page');
    if (page >= 1 && page <= totalPages) {
      _currentPage = page;
      notifyListeners();
    }
  }

  void setPageSize(int size) {
    debugPrint('📏 [CONSOLE LOG] Report Page Size: $size');
    _pageSize = size;
    _currentPage = 1;
    notifyListeners();
  }

  void sortBy(String column) {
    debugPrint('🔀 [CONSOLE LOG] Report Sort By Column: "$column"');
    if (_sortColumn == column) {
      _sortAscending = !_sortAscending;
    } else {
      _sortColumn = column;
      _sortAscending = true;
    }
    notifyListeners();
  }
}
