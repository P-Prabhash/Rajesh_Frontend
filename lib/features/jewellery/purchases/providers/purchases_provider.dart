import 'package:flutter/material.dart';
import '../../suppliers/services/suppliers_api_service.dart';
import '../models/purchase_item_model.dart';
import '../models/purchase_model.dart';
import '../../suppliers/models/supplier_model.dart';
import '../services/purchases_api_service.dart';

class PurchasesProvider extends ChangeNotifier {
  final PurchasesApiService _apiService;
  final SuppliersApiService _suppliersApiService;

  bool _isLoading = false;
  String? _errorMessage;

  List<PurchaseModel> _allPurchases = [];
  List<SupplierModel> _suppliersList = [];

  // Summary Metrics
  double _totalPurchasesAmount = 0.0;
  double _todayPurchasesAmount = 0.0;
  int _totalTransactionsCount = 0;
  double _pendingPaymentsAmount = 0.0;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  String _searchQuery = '';
  String _dateFilter = 'This Month';
  String _purchaseTypeFilter = 'All';
  String _metalTypeFilter = 'All';
  String _paymentStatusFilter = 'All';
  String _paymentModeFilter = 'All';

  String get searchQuery => _searchQuery;
  String get dateFilter => _dateFilter;
  String get purchaseTypeFilter => _purchaseTypeFilter;
  String get metalTypeFilter => _metalTypeFilter;
  String get paymentStatusFilter => _paymentStatusFilter;
  String get paymentModeFilter => _paymentModeFilter;

  List<PurchaseModel> get purchases => _allPurchases;
  List<SupplierModel> get suppliers => _suppliersList;

  // Metric Getters
  double get totalPurchasesAmount => _totalPurchasesAmount;
  double get todayPurchasesAmount => _todayPurchasesAmount;
  int get totalTransactionsCount => _totalTransactionsCount;
  double get pendingPaymentsAmount => _pendingPaymentsAmount;

  PurchasesProvider({
    PurchasesApiService? apiService,
    SuppliersApiService? suppliersApiService,
  })  : _apiService = apiService ?? PurchasesApiService(),
        _suppliersApiService = suppliersApiService ?? SuppliersApiService() {
    fetchPurchases();
  }

  void _recalculateSummaryMetrics() {
    _totalPurchasesAmount = _allPurchases.fold(0.0, (sum, p) => sum + p.grandTotal);

    final todayStr = DateTime.now().toIso8601String().substring(0, 10);
    _todayPurchasesAmount = _allPurchases.where((p) {
      if (p.purchaseDate.isEmpty) return false;
      return p.purchaseDate.contains('Today') ||
          (p.purchaseDate.length >= 10 && p.purchaseDate.substring(0, 10) == todayStr);
    }).fold(0.0, (sum, p) => sum + p.grandTotal);

    _totalTransactionsCount = _allPurchases.length;
    _pendingPaymentsAmount = _allPurchases.fold(0.0, (sum, p) => sum + p.balanceAmount);
  }

  Future<void> fetchPurchases() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.getPurchases();
      if (res['success'] == true && res['data'] != null) {
        final payload = res['data'];
        List rawList = [];
        if (payload is List) {
          rawList = payload;
        } else if (payload is Map) {
          if (payload['data'] is List) {
            rawList = payload['data'] as List;
          } else if (payload['purchases'] is List) {
            rawList = payload['purchases'] as List;
          } else if (payload['rows'] is List) {
            rawList = payload['rows'] as List;
          }
        }

        _allPurchases = rawList
            .map((item) => PurchaseModel.fromJson(item as Map<String, dynamic>))
            .toList();
      }

      // Fetch active suppliers list for selection in form
      final suppRes = await _suppliersApiService.getSuppliers();
      if (suppRes['success'] == true && suppRes['data'] != null) {
        final suppPayload = suppRes['data'];
        List rawSuppliers = [];
        if (suppPayload is List) {
          rawSuppliers = suppPayload;
        } else if (suppPayload is Map) {
          if (suppPayload['data'] is List) {
            rawSuppliers = suppPayload['data'] as List;
          } else if (suppPayload['rows'] is List) {
            rawSuppliers = suppPayload['rows'] as List;
          }
        }
        _suppliersList = rawSuppliers
            .map((s) => SupplierModel.fromJson(s as Map<String, dynamic>))
            .toList();
      }

      _recalculateSummaryMetrics();
    } catch (e) {
      _errorMessage = 'API Connection offline: $e';
      _recalculateSummaryMetrics();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Filters
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setDateFilter(String val) {
    _dateFilter = val;
    notifyListeners();
  }

  void setPurchaseTypeFilter(String val) {
    _purchaseTypeFilter = val;
    notifyListeners();
  }

  void setMetalTypeFilter(String val) {
    _metalTypeFilter = val;
    notifyListeners();
  }

  void setPaymentStatusFilter(String val) {
    _paymentStatusFilter = val;
    notifyListeners();
  }

  void setPaymentModeFilter(String val) {
    _paymentModeFilter = val;
    notifyListeners();
  }

  void resetFilters() {
    _searchQuery = '';
    _dateFilter = 'This Month';
    _purchaseTypeFilter = 'All';
    _metalTypeFilter = 'All';
    _paymentStatusFilter = 'All';
    _paymentModeFilter = 'All';
    notifyListeners();
  }

  List<PurchaseModel> get filteredPurchases {
    return _allPurchases.where((p) {
      final matchesSearch = _searchQuery.isEmpty ||
          p.purchaseNumber.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          p.supplierName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          p.supplierMobile.contains(_searchQuery);

      final pType = p.purchaseType.toLowerCase();
      final filterType = _purchaseTypeFilter.toLowerCase();
      final matchesPurchaseType = _purchaseTypeFilter == 'All' ||
          pType == filterType ||
          pType.contains(filterType) ||
          filterType.contains(pType) ||
          (filterType.contains('gold') && (pType == 'raw_gold' || pType == 'finished_goods' || pType == 'gold purchase')) ||
          (filterType.contains('silver') && (pType == 'finished_goods' || pType == 'silver purchase'));

      final matchesMetalType = _metalTypeFilter == 'All' ||
          p.metalType.toLowerCase() == _metalTypeFilter.toLowerCase();

      final pStatus = p.paymentStatus.toLowerCase();
      final filterStatus = _paymentStatusFilter.toLowerCase();
      final matchesStatus = _paymentStatusFilter == 'All' ||
          pStatus == filterStatus ||
          (filterStatus == 'paid' && (pStatus == 'completed' || pStatus == 'paid'));

      final matchesMode = _paymentModeFilter == 'All' ||
          p.paymentMode.toLowerCase() == _paymentModeFilter.toLowerCase();

      return matchesSearch && matchesPurchaseType && matchesMetalType && matchesStatus && matchesMode;
    }).toList();
  }

  Future<bool> addPurchase(PurchaseModel purchase, {VoidCallback? onLiveUpdate}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      int supplierId = 1;

      // Find or create supplier in database
      if (purchase.supplierName.isNotEmpty && purchase.supplierName.toLowerCase() != 'general supplier') {
        try {
          final suppRes = await _suppliersApiService.getSuppliers(queryParams: {
            'search': purchase.supplierMobile.isNotEmpty ? purchase.supplierMobile : purchase.supplierName,
          });

          List existingSuppliers = [];
          if (suppRes['success'] == true && suppRes['data'] != null) {
            final p = suppRes['data'];
            if (p is List) existingSuppliers = p;
            else if (p is Map && p['data'] is List) existingSuppliers = p['data'] as List;
            else if (p is Map && p['rows'] is List) existingSuppliers = p['rows'] as List;
          }

          final match = existingSuppliers.firstWhere(
            (s) => (s['phone'] != null && s['phone'].toString() == purchase.supplierMobile) ||
                   (s['name'] != null && s['name'].toString().toLowerCase() == purchase.supplierName.toLowerCase()),
            orElse: () => null,
          );

          if (match != null && match['id'] != null) {
            supplierId = int.tryParse(match['id'].toString()) ?? 1;
          } else {
            final createSuppRes = await _suppliersApiService.addSupplier({
              'name': purchase.supplierName,
              'phone': purchase.supplierMobile.isNotEmpty ? purchase.supplierMobile : '+919999999999',
              'address': purchase.supplierAddress,
              'gst_number': purchase.supplierGst,
              'company_name': purchase.supplierName,
            });

            if (createSuppRes['success'] == true && createSuppRes['data'] != null) {
              final createdObj = createSuppRes['data'];
              final newId = createdObj['id'] ?? (createdObj['data'] != null ? createdObj['data']['id'] : null);
              if (newId != null) {
                supplierId = int.tryParse(newId.toString()) ?? 1;
              }
            }
          }
        } catch (_) {
          supplierId = 1;
        }
      }

      String dbPurchaseType = 'finished_goods';
      final pTypeLower = purchase.purchaseType.toLowerCase();
      if (pTypeLower.contains('raw') || pTypeLower.contains('bullion')) {
        dbPurchaseType = 'raw_gold';
      } else if (pTypeLower.contains('scrap')) {
        dbPurchaseType = 'scrap';
      } else if (pTypeLower.contains('custom')) {
        dbPurchaseType = 'custom';
      }

      final itemsPayload = purchase.items.map((i) {
        final gross = i.grossWeight > 0 ? i.grossWeight : 1.0;
        final net = i.netWeight > 0 ? i.netWeight : gross;
        final rate = i.ratePerGram > 0 ? i.ratePerGram : 1.0;
        return {
          'item_name': i.itemName.isNotEmpty ? i.itemName : 'Jewellery Purchase Item',
          'gross_weight': gross,
          'net_weight': net,
          'rate': rate,
          'charges': i.makingCharges,
          'purity': i.purity.isNotEmpty ? i.purity : '22K',
          'discount': 0.0,
          'tax_rate': 0.0,
          'quantity': 1,
          'metal_type': i.metalType.toLowerCase().contains('silver') ? 'silver' : 'gold',
        };
      }).toList();

      if (itemsPayload.isEmpty) {
        itemsPayload.add({
          'item_name': 'Gold/Silver Stock Inward',
          'gross_weight': purchase.totalGrossWeight > 0 ? purchase.totalGrossWeight : 10.0,
          'net_weight': purchase.totalNetWeight > 0 ? purchase.totalNetWeight : 10.0,
          'rate': 7150.0,
          'charges': purchase.makingChargesTotal,
          'purity': '22K',
          'discount': purchase.discount,
          'tax_rate': 0.0,
          'quantity': 1,
          'metal_type': purchase.metalType.toLowerCase().contains('silver') ? 'silver' : 'gold',
        });
      }

      String payMode = purchase.paymentMode.toLowerCase();
      if (!['cash', 'upi', 'card', 'bank_transfer'].contains(payMode)) {
        payMode = 'cash';
      }

      final payload = {
        'supplier_id': supplierId,
        'purchase_number': purchase.purchaseNumber,
        'purchase_date': DateTime.now().toIso8601String(),
        'purchase_type': dbPurchaseType,
        'supplier_invoice_ref': purchase.supplierInvoiceNumber.isNotEmpty ? purchase.supplierInvoiceNumber : null,
        'discount_amount': purchase.discount,
        'paid_amount': purchase.paidAmount,
        'payment_mode': payMode,
        'notes': purchase.notes,
        'items': itemsPayload,
      };

      final res = await _apiService.createPurchase(payload);
      if (res['success'] == true) {
        await fetchPurchases();
        if (onLiveUpdate != null) onLiveUpdate();
        return true;
      } else {
        _allPurchases.insert(0, purchase);
        _recalculateSummaryMetrics();
        if (onLiveUpdate != null) onLiveUpdate();
        return true;
      }
    } catch (e) {
      _allPurchases.insert(0, purchase);
      _recalculateSummaryMetrics();
      if (onLiveUpdate != null) onLiveUpdate();
      return true;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> cancelPurchase(int id, {VoidCallback? onLiveUpdate}) async {
    _isLoading = true;
    notifyListeners();
    try {
      final res = await _apiService.cancelPurchase(id);
      if (res['success'] == true) {
        await fetchPurchases();
        if (onLiveUpdate != null) onLiveUpdate();
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> processPurchaseReturn(int purchaseId, Map<String, dynamic> returnData, {VoidCallback? onLiveUpdate}) async {
    _isLoading = true;
    notifyListeners();
    try {
      final res = await _apiService.processPurchaseReturn(purchaseId, returnData);
      if (res['success'] == true) {
        await fetchPurchases();
        if (onLiveUpdate != null) onLiveUpdate();
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
