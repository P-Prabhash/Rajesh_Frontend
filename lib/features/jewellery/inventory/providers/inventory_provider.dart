import 'package:flutter/material.dart';
import '../models/inventory_item_model.dart';
import '../models/stock_movement_model.dart';
import '../services/inventory_api_service.dart';

class InventoryProvider extends ChangeNotifier {
  final InventoryApiService _apiService;

  bool _isLoading = false;
  String? _errorMessage;

  int _selectedTab = 0; // 0: All, 1: Gold, 2: Silver

  List<InventoryItemModel> _allItems = [];
  List<StockMovementModel> _movements = [];

  // Filter States
  String _searchQuery = '';
  String _metalFilter = 'All';
  String _categoryFilter = 'All';
  String _purityFilter = 'All';
  String _statusFilter = 'All';

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get selectedTab => _selectedTab;

  String get searchQuery => _searchQuery;
  String get metalFilter => _metalFilter;
  String get categoryFilter => _categoryFilter;
  String get purityFilter => _purityFilter;
  String get statusFilter => _statusFilter;

  List<InventoryItemModel> get items => _allItems;
  List<StockMovementModel> get movements => _movements;

  InventoryProvider({InventoryApiService? apiService})
      : _apiService = apiService ?? InventoryApiService() {
    fetchInventory();
  }

  Future<void> fetchInventory() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.getInventory();
      if (res['success'] == true && res['data'] != null) {
        final payload = res['data'];
        List rawList = [];
        if (payload is List) {
          rawList = payload;
        } else if (payload is Map) {
          if (payload['data'] is List) {
            rawList = payload['data'] as List;
          } else if (payload['inventory'] is List) {
            rawList = payload['inventory'] as List;
          } else if (payload['rows'] is List) {
            rawList = payload['rows'] as List;
          }
        }

        _allItems = rawList
            .map((item) => InventoryItemModel.fromJson(item as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      _errorMessage = 'API Connection offline: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchGoldInventory() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.getGoldInventory();
      if (res['success'] == true && res['data'] != null) {
        final payload = res['data'];
        List rawList = [];
        if (payload is List) {
          rawList = payload;
        } else if (payload is Map && payload['data'] is List) {
          rawList = payload['data'] as List;
        }

        _allItems = rawList
            .map((item) => InventoryItemModel.fromJson(item as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchSilverInventory() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.getSilverInventory();
      if (res['success'] == true && res['data'] != null) {
        final payload = res['data'];
        List rawList = [];
        if (payload is List) {
          rawList = payload;
        } else if (payload is Map && payload['data'] is List) {
          rawList = payload['data'] as List;
        }

        _allItems = rawList
            .map((item) => InventoryItemModel.fromJson(item as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Tab & Filters Selection
  int get totalItemsCount => filteredItems.fold(0, (sum, i) => sum + i.availableQuantity);

  double get goldStockGrams => filteredItems
      .where((i) => i.metalType.toLowerCase() == 'gold')
      .fold(0.0, (sum, i) => sum + (i.netWeight * i.availableQuantity));

  double get silverStockGrams => filteredItems
      .where((i) => i.metalType.toLowerCase() == 'silver')
      .fold(0.0, (sum, i) => sum + (i.netWeight * i.availableQuantity));

  double get totalStockValuation =>
      filteredItems.fold(0.0, (sum, i) => sum + (i.purchaseCost > 0 ? (i.purchaseCost * i.availableQuantity) : (i.sellingPrice * i.availableQuantity)));

  void setSelectedTab(int tabIndex) {
    _selectedTab = tabIndex;
    if (tabIndex == 1) {
      _metalFilter = 'Gold';
      fetchGoldInventory();
    } else if (tabIndex == 2) {
      _metalFilter = 'Silver';
      fetchSilverInventory();
    } else {
      _metalFilter = 'All';
      fetchInventory();
    }
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setMetalFilter(String val) {
    _metalFilter = val;
    notifyListeners();
  }

  void setCategoryFilter(String val) {
    _categoryFilter = val;
    notifyListeners();
  }

  void setPurityFilter(String val) {
    _purityFilter = val;
    notifyListeners();
  }

  void setStatusFilter(String val) {
    _statusFilter = val;
    notifyListeners();
  }

  void resetFilters() {
    _searchQuery = '';
    _metalFilter = 'All';
    _categoryFilter = 'All';
    _purityFilter = 'All';
    _statusFilter = 'All';
    _selectedTab = 0;
    fetchInventory();
  }

  List<InventoryItemModel> get filteredItems {
    return _allItems.where((item) {
      final matchesSearch = _searchQuery.isEmpty ||
          item.itemName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item.itemCode.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item.barcode.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesMetal = _metalFilter == 'All' || item.metalType.toLowerCase() == _metalFilter.toLowerCase();
      final matchesCategory = _categoryFilter == 'All' || item.category.toLowerCase() == _categoryFilter.toLowerCase();
      final matchesPurity = _purityFilter == 'All' || item.purity.toLowerCase() == _purityFilter.toLowerCase();
      final matchesStatus = _statusFilter == 'All' || item.status.toLowerCase() == _statusFilter.toLowerCase();

      return matchesSearch && matchesMetal && matchesCategory && matchesPurity && matchesStatus;
    }).toList();
  }

  Future<bool> addItem(InventoryItemModel item, {VoidCallback? onLiveUpdate}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final payload = {
        'item_name': item.itemName,
        'metal_type': item.metalType.toLowerCase(),
        'category': item.category,
        'purity': item.purity,
        'gross_weight': item.grossWeight,
        'stone_weight': item.stoneWeight,
        'net_weight': item.netWeight,
        'quantity': item.availableQuantity > 0 ? item.availableQuantity : item.openingQuantity,
        'rate': item.metalRate,
        'making_charge_per_gram': item.makingCharges,
        'purchase_cost': item.purchaseCost,
        'selling_price': item.sellingPrice,
        'barcode': item.barcode.isNotEmpty ? item.barcode : null,
        'stock_location': item.stockLocation.isNotEmpty ? item.stockLocation : 'Main Vault',
      };

      final res = await _apiService.addItem(payload);
      if (res['success'] == true) {
        await fetchInventory();
        if (onLiveUpdate != null) onLiveUpdate();
        return true;
      } else {
        _errorMessage = res['message']?.toString() ?? 'Failed to add inventory item';
        return false;
      }
    } catch (e) {
      _errorMessage = 'API Connection error: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addInventoryItem(InventoryItemModel item) async {
    return addItem(item);
  }

  Future<bool> updateItem(int id, InventoryItemModel item, {VoidCallback? onLiveUpdate}) async {
    _isLoading = true;
    notifyListeners();
    try {
      final payload = {
        'item_name': item.itemName,
        'metal_type': item.metalType.toLowerCase(),
        'category': item.category,
        'purity': item.purity,
        'gross_weight': item.grossWeight,
        'stone_weight': item.stoneWeight,
        'net_weight': item.netWeight,
        'quantity': item.availableQuantity,
        'rate': item.metalRate,
        'making_charge_per_gram': item.makingCharges,
        'purchase_cost': item.purchaseCost,
        'selling_price': item.sellingPrice,
        'barcode': item.barcode.isNotEmpty ? item.barcode : null,
        'stock_location': item.stockLocation.isNotEmpty ? item.stockLocation : 'Main Vault',
      };

      final res = await _apiService.updateItem(id, payload);
      if (res['success'] == true) {
        await fetchInventory();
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

  Future<bool> deleteItem(int id, {VoidCallback? onLiveUpdate}) async {
    _isLoading = true;
    notifyListeners();
    try {
      final res = await _apiService.deleteItem(id);
      if (res['success'] == true) {
        await fetchInventory();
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

  Future<bool> adjustStock(dynamic itemIdOrCode, dynamic quantity, String reason, {VoidCallback? onLiveUpdate}) async {
    _isLoading = true;
    notifyListeners();

    try {
      int parsedItemId = 1;
      if (itemIdOrCode is int) {
        parsedItemId = itemIdOrCode;
      } else {
        final match = _allItems.firstWhere(
          (i) => i.itemCode.toLowerCase() == itemIdOrCode.toString().toLowerCase(),
          orElse: () => _allItems.isNotEmpty ? _allItems.first : InventoryItemModel(
            id: '1', itemCode: 'GLD-RNG-101', itemName: 'Ring', metalType: 'gold', category: 'Rings', purity: '22K', grossWeight: 10, netWeight: 10, availableQuantity: 1, metalRate: 6800, purchaseCost: 50000, sellingPrice: 58000, valuation: 58000, stockStatus: 'in_stock'
          ),
        );
        parsedItemId = int.tryParse(match.id) ?? 1;
      }

      int qty = 1;
      if (quantity is num) {
        qty = quantity.abs().toInt();
      } else {
        qty = int.tryParse(quantity.toString())?.abs() ?? 1;
      }

      String type = 'addition';
      if (quantity is num && quantity < 0) {
        type = 'reduction';
      }

      final res = await _apiService.adjustStock({
        'item_id': parsedItemId,
        'adjustment_type': type,
        'quantity': qty,
        'reason': reason.isNotEmpty ? reason : 'Physical stock audit recount',
      });

      if (res['success'] == true) {
        await fetchInventory();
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
