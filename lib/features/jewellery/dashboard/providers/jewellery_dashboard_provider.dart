import 'package:flutter/material.dart';
import '../services/dashboard_api_service.dart';

class JewelleryDashboardProvider extends ChangeNotifier {
  final DashboardApiService _apiService;

  bool _isLoading = false;
  String? _errorMessage;

  String _selectedSalesFilter = 'This Month';
  String _searchQuery = '';
  String _selectedTypeFilter = 'All';

  double _todaySales = 0.0;
  int _totalCustomers = 0;
  int _inventoryItems = 0;
  double _purchaseAmount = 0.0;

  List<double> _salesChartPoints = [12000, 18000, 15000, 24000, 32000, 28000, 48520];
  List<Map<String, dynamic>> _recentTransactions = [];
  List<Map<String, dynamic>> _quickActions = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get selectedSalesFilter => _selectedSalesFilter;
  String get searchQuery => _searchQuery;
  String get selectedTypeFilter => _selectedTypeFilter;

  double get todaySales => _todaySales;
  int get totalCustomers => _totalCustomers;
  int get inventoryItems => _inventoryItems;
  double get purchaseAmount => _purchaseAmount;

  List<double> get salesChartPoints => _salesChartPoints;
  List<Map<String, dynamic>> get quickActions => _quickActions;

  JewelleryDashboardProvider({DashboardApiService? apiService})
      : _apiService = apiService ?? DashboardApiService() {
    fetchDashboardData();
  }

  Future<void> fetchDashboardData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      String? period;
      if (_selectedSalesFilter == 'Today') {
        period = 'today';
      } else if (_selectedSalesFilter == 'This Week') {
        period = 'week';
      } else if (_selectedSalesFilter == 'This Month') {
        period = 'month';
      } else if (_selectedSalesFilter == 'This Year') {
        period = 'year';
      }

      // 1. Overview KPI Metrics
      final overviewRes = await _apiService.getOverview(period: period);
      if (overviewRes['success'] == true && overviewRes['data'] != null) {
        final data = overviewRes['data'];
        if (data is Map<String, dynamic>) {
          _todaySales = _parseDouble(data, ['todaysSales', 'today_sales', 'todaySales', 'sales']);
          _totalCustomers = _parseInt(data, ['totalCustomers', 'total_customers', 'customers_count']);
          _inventoryItems = _parseInt(data, ['inventoryItemsCount', 'inventory_items', 'inventoryItems']);
          _purchaseAmount = _parseDouble(data, ['purchaseAmount', 'purchase_amount', 'purchases']);

          if (data['recentTransactions'] is List) {
            _recentTransactions = List<Map<String, dynamic>>.from(data['recentTransactions']);
          }
        }
      }

      // 2. Summary Totals from /api/dashboard/summary
      final summaryRes = await _apiService.getSummary();
      if (summaryRes['success'] == true && summaryRes['data'] != null) {
        final data = summaryRes['data'];
        if (data is Map<String, dynamic>) {
          if (data['sales'] is Map) {
            final salesMap = data['sales'] as Map<String, dynamic>;
            final totalSalesAmt = _parseDouble(salesMap, ['total_sales_amount', 'total_collected_amount']);
            if (totalSalesAmt > 0) {
              _todaySales = totalSalesAmt;
            }
          }
          if (data['purchases'] is Map) {
            final purchMap = data['purchases'] as Map<String, dynamic>;
            final totalPurchAmt = _parseDouble(purchMap, ['total_purchase_expenditure', 'total_paid_amount']);
            if (totalPurchAmt > 0) {
              _purchaseAmount = totalPurchAmt;
            }
          }
        }
      }

      // 3. Sales Trend Overview from /api/dashboard/sales-overview
      final salesOverviewRes = await _apiService.getSalesOverview();
      if (salesOverviewRes['success'] == true && salesOverviewRes['data'] != null) {
        final payload = salesOverviewRes['data'];
        List rawList = [];
        if (payload is List) {
          rawList = payload;
        } else if (payload is Map && payload['data'] is List) {
          rawList = payload['data'] as List;
        }

        final points = rawList
            .map((e) => _parseDouble(e as Map<String, dynamic>, ['totalSales', 'total_sales', 'sales']))
            .where((p) => p > 0)
            .toList();

        if (points.isNotEmpty) {
          _salesChartPoints = points;
        }
      }

      // 4. Combined Recent Transactions from /api/dashboard/recent-transactions
      final recentRes = await _apiService.getRecentTransactions();
      if (recentRes['success'] == true && recentRes['data'] != null) {
        final payload = recentRes['data'];
        if (payload is List) {
          _recentTransactions = List<Map<String, dynamic>>.from(payload);
        } else if (payload is Map && payload['data'] is List) {
          _recentTransactions = List<Map<String, dynamic>>.from(payload['data']);
        }
      }

      // 5. Quick Actions Shortcut Metadata from /api/dashboard/quick-actions
      final actionsRes = await _apiService.getQuickActions();
      if (actionsRes['success'] == true && actionsRes['data'] != null) {
        final payload = actionsRes['data'];
        if (payload is List) {
          _quickActions = List<Map<String, dynamic>>.from(payload);
        }
      }

    } catch (e) {
      _errorMessage = 'Unable to connect to database API: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  double _parseDouble(Map<String, dynamic> data, List<String> keys) {
    for (final k in keys) {
      if (data.containsKey(k) && data[k] != null) {
        final val = data[k];
        if (val is num) return val.toDouble();
        if (val is String) return double.tryParse(val) ?? 0.0;
      }
    }
    return 0.0;
  }

  int _parseInt(Map<String, dynamic> data, List<String> keys) {
    for (final k in keys) {
      if (data.containsKey(k) && data[k] != null) {
        final val = data[k];
        if (val is num) return val.toInt();
        if (val is String) return int.tryParse(val) ?? 0;
      }
    }
    return 0;
  }

  void setSalesFilter(String filter) {
    _selectedSalesFilter = filter;
    fetchDashboardData();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setTypeFilter(String type) {
    _selectedTypeFilter = type;
    notifyListeners();
  }

  List<Map<String, dynamic>> get filteredTransactions {
    return _recentTransactions.where((tx) {
      final matchesQuery = _searchQuery.isEmpty ||
          (tx['id']?.toString().toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (tx['partyName']?.toString().toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (tx['referenceNumber']?.toString().toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);

      final txType = tx['transactionType']?.toString().toLowerCase() ?? '';
      final filterType = _selectedTypeFilter.toLowerCase();
      final matchesType = _selectedTypeFilter == 'All' ||
          txType == filterType ||
          txType.contains(filterType) ||
          filterType.contains(txType);

      return matchesQuery && matchesType;
    }).toList();
  }
}
