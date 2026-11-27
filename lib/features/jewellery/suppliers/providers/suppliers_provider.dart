import 'package:flutter/material.dart';
import '../models/supplier_model.dart';
import '../services/suppliers_api_service.dart';

class SuppliersProvider extends ChangeNotifier {
  final SuppliersApiService _apiService;

  bool _isLoading = false;
  String? _errorMessage;

  List<SupplierModel> _allSuppliers = [];

  // Filter & Search States
  String _searchQuery = '';
  String _statusFilter = 'All';
  String _typeFilter = 'All';
  String _cityFilter = 'All';
  String _stateFilter = 'All';

  // Pagination States
  int _currentPage = 1;
  int _pageSize = 10;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  String get searchQuery => _searchQuery;
  String get statusFilter => _statusFilter;
  String get typeFilter => _typeFilter;
  String get cityFilter => _cityFilter;
  String get stateFilter => _stateFilter;

  int get currentPage => _currentPage;
  int get pageSize => _pageSize;

  int get totalRecords => filteredSuppliers.length;
  int get totalPages => (totalRecords / _pageSize).ceil() == 0 ? 1 : (totalRecords / _pageSize).ceil();

  // Metrics
  int get totalSuppliersCount => _allSuppliers.length;
  int get activeSuppliersCount => _allSuppliers.where((s) => s.status == 'Active').length;
  double get totalPurchasesAmount => _allSuppliers.fold(0.0, (sum, s) => sum + s.totalPurchasesAmount);
  double get outstandingBalanceTotal => _allSuppliers.fold(0.0, (sum, s) => sum + s.outstandingBalance);

  List<SupplierModel> get filteredSuppliers {
    return _allSuppliers.where((s) {
      final matchesSearch = _searchQuery.isEmpty ||
          s.supplierName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          s.mobileNumber.contains(_searchQuery) ||
          s.supplierId.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          s.contactPerson.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesStatus = _statusFilter == 'All' || s.status.toLowerCase() == _statusFilter.toLowerCase();
      final matchesType = _typeFilter == 'All' || s.supplierType.toLowerCase() == _typeFilter.toLowerCase();
      final matchesCity = _cityFilter == 'All' || s.city.toLowerCase() == _cityFilter.toLowerCase();
      final matchesState = _stateFilter == 'All' || s.state.toLowerCase() == _stateFilter.toLowerCase();

      return matchesSearch && matchesStatus && matchesType && matchesCity && matchesState;
    }).toList();
  }

  List<SupplierModel> get paginatedSuppliers {
    final filtered = filteredSuppliers;
    final startIndex = (_currentPage - 1) * _pageSize;
    if (startIndex >= filtered.length) return [];
    final endIndex = startIndex + _pageSize;
    return filtered.sublist(startIndex, endIndex > filtered.length ? filtered.length : endIndex);
  }

  SuppliersProvider({SuppliersApiService? apiService})
      : _apiService = apiService ?? SuppliersApiService() {
    fetchSuppliers();
  }

  Future<void> fetchSuppliers() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.getSuppliers();
      if (res['success'] == true && res['data'] != null) {
        final payload = res['data'];
        final data = payload['data']; // Unwrapping backend standard response structure
        if (data is List) {
          _allSuppliers = data.map((i) => SupplierModel.fromJson(i as Map<String, dynamic>)).toList();
        } else if (payload is List) {
          _allSuppliers = payload.map((i) => SupplierModel.fromJson(i as Map<String, dynamic>)).toList();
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

  void setTypeFilter(String type) {
    _typeFilter = type;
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
    _typeFilter = 'All';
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

  Future<bool> addSupplier(SupplierModel supplier) async {
    try {
      final res = await _apiService.addSupplier({
        'name': supplier.supplierName,
        'company_name': supplier.contactPerson, // Maps to company_name based on provided body
        'phone': supplier.mobileNumber,
        'gst_number': supplier.gstNumber,
      });

      if (res['success'] == true) {
        await fetchSuppliers();
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    }
  }

  Future<bool> updateSupplier(SupplierModel supplier) async {
    try {
      final res = await _apiService.updateSupplier(supplier.id, {
        'name': supplier.supplierName,
        'company_name': supplier.contactPerson,
        'phone': supplier.mobileNumber,
        'gst_number': supplier.gstNumber,
      });

      if (res['success'] == true) {
        await fetchSuppliers();
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    }
  }

  Future<bool> deactivateSupplier(String id) async {
    try {
      final res = await _apiService.deactivateSupplier(id);
      if (res['success'] == true) {
        await fetchSuppliers();
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    }
  }
}
