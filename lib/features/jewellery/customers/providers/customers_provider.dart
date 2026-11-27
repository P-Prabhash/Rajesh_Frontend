import 'package:flutter/material.dart';
import '../models/customer_model.dart';
import '../services/customers_api_service.dart';

class CustomersProvider extends ChangeNotifier {
  final CustomersApiService _apiService;

  bool _isLoading = false;
  String? _errorMessage;

  List<CustomerModel> _allCustomers = [];

  // Filter & Search States
  String _searchQuery = '';
  String _statusFilter = 'All';
  String _cityFilter = 'All';
  String _stateFilter = 'All';

  // Pagination States
  int _currentPage = 1;
  int _pageSize = 10;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  String get searchQuery => _searchQuery;
  String get statusFilter => _statusFilter;
  String get cityFilter => _cityFilter;
  String get stateFilter => _stateFilter;

  int get currentPage => _currentPage;
  int get pageSize => _pageSize;

  int get totalRecords => filteredCustomers.length;
  int get totalPages => (totalRecords / _pageSize).ceil() == 0 ? 1 : (totalRecords / _pageSize).ceil();

  // Metrics
  int get totalCustomersCount => _allCustomers.length;
  int get activeCustomersCount => _allCustomers.where((c) => c.status == 'Active').length;
  int get newCustomersCount => _allCustomers.where((c) => c.createdDate.contains('2026') || c.createdDate.contains('Nov')).length;
  double get totalSalesGenerated => _allCustomers.fold(0.0, (sum, c) => sum + c.totalSalesAmount + c.totalPurchasesAmount);

  List<CustomerModel> get filteredCustomers {
    return _allCustomers.where((c) {
      final matchesSearch = _searchQuery.isEmpty ||
          c.customerName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          c.mobileNumber.contains(_searchQuery) ||
          c.customerId.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesStatus = _statusFilter == 'All' || c.status.toLowerCase() == _statusFilter.toLowerCase();
      final matchesCity = _cityFilter == 'All' || c.city.toLowerCase() == _cityFilter.toLowerCase();
      final matchesState = _stateFilter == 'All' || c.state.toLowerCase() == _stateFilter.toLowerCase();

      return matchesSearch && matchesStatus && matchesCity && matchesState;
    }).toList();
  }

  List<CustomerModel> get paginatedCustomers {
    final filtered = filteredCustomers;
    final startIndex = (_currentPage - 1) * _pageSize;
    if (startIndex >= filtered.length) return [];
    final endIndex = startIndex + _pageSize;
    return filtered.sublist(startIndex, endIndex > filtered.length ? filtered.length : endIndex);
  }

  CustomersProvider({CustomersApiService? apiService})
      : _apiService = apiService ?? CustomersApiService() {
    fetchCustomers();
  }

  Future<void> fetchCustomers() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.getCustomers();
      if (res['success'] == true && res['data'] != null) {
        final payload = res['data'];
        final data = payload['data']; // Unwrapping backend standard response structure
        if (data is List) {
          _allCustomers = data.map((i) => CustomerModel.fromJson(i as Map<String, dynamic>)).toList();
        } else if (payload is List) {
          _allCustomers = payload.map((i) => CustomerModel.fromJson(i as Map<String, dynamic>)).toList();
        }
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _currentPage = 1;
    notifyListeners();
  }

  void setStatusFilter(String status) {
    _statusFilter = status;
    _currentPage = 1;
    notifyListeners();
  }

  void setCityFilter(String city) {
    _cityFilter = city;
    _currentPage = 1;
    notifyListeners();
  }

  void setStateFilter(String state) {
    _stateFilter = state;
    _currentPage = 1;
    notifyListeners();
  }

  void resetFilters() {
    _searchQuery = '';
    _statusFilter = 'All';
    _cityFilter = 'All';
    _stateFilter = 'All';
    _currentPage = 1;
    notifyListeners();
  }

  void setPage(int page) {
    if (page >= 1 && page <= totalPages) {
      _currentPage = page;
      notifyListeners();
    }
  }

  void setPageSize(int size) {
    _pageSize = size;
    _currentPage = 1;
    notifyListeners();
  }

  Future<bool> addCustomer(CustomerModel customer) async {
    try {
      final res = await _apiService.addCustomer({
        'name': customer.customerName,
        'phone': customer.mobileNumber,
        'alternate_mobile': customer.altMobileNumber,
        'email': customer.email,
        'address': customer.addressLine1,
        'city': customer.city,
        'state': customer.state,
        'pincode': customer.pincode,
        'gst_number': customer.gstNumber,
        'notes': customer.notes,
      });

      if (res['success'] == true) {
        await fetchCustomers(); // Refresh the list
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    }
  }

  Future<bool> updateCustomer(CustomerModel customer) async {
    try {
      final res = await _apiService.updateCustomer(customer.id, {
        'name': customer.customerName,
        'phone': customer.mobileNumber,
        'alternate_mobile': customer.altMobileNumber,
        'email': customer.email,
        'address': customer.addressLine1,
        'city': customer.city,
        'state': customer.state,
        'pincode': customer.pincode,
        'gst_number': customer.gstNumber,
        'notes': customer.notes,
      });

      if (res['success'] == true) {
        await fetchCustomers(); // Refresh the list
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    }
  }

  Future<bool> deactivateCustomer(String id) async {
    try {
      final res = await _apiService.deactivateCustomer(id);
      if (res['success'] == true) {
        await fetchCustomers(); // Refresh the list
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    }
  }
}
