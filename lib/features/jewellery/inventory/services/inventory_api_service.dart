import '../../../../core/network/api_client.dart';

class InventoryApiService {
  final ApiClient _apiClient;

  InventoryApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Map<String, dynamic> _processResponse(dynamic data) {
    if (data is Map<String, dynamic>) {
      return {
        'success': true,
        'data': data['data'] ?? data,
        'pagination': data['pagination']
      };
    }
    return {'success': true, 'data': data};
  }

  Future<Map<String, dynamic>> getInventory({Map<String, dynamic>? queryParams}) async {
    try {
      final res = await _apiClient.get('/inventory', queryParameters: queryParams);
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getGoldInventory() async {
    try {
      final res = await _apiClient.get('/inventory/gold');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getSilverInventory() async {
    try {
      final res = await _apiClient.get('/inventory/silver');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getInventoryItemById(int id) async {
    try {
      final res = await _apiClient.get('/inventory/$id');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> addItem(Map<String, dynamic> itemData) async {
    try {
      final res = await _apiClient.post('/inventory', data: itemData);
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> updateItem(int id, Map<String, dynamic> itemData) async {
    try {
      final res = await _apiClient.put('/inventory/$id', data: itemData);
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> deleteItem(int id) async {
    try {
      final res = await _apiClient.delete('/inventory/$id');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> adjustStock(Map<String, dynamic> adjustmentData) async {
    try {
      final res = await _apiClient.post('/inventory/stock-adjustments', data: adjustmentData);
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
