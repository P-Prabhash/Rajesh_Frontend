import '../../../../core/network/api_client.dart';

class PurchasesApiService {
  final ApiClient _apiClient;

  PurchasesApiService({ApiClient? apiClient})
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

  Future<Map<String, dynamic>> getPurchases({Map<String, dynamic>? queryParams}) async {
    try {
      final res = await _apiClient.get('/purchases', queryParameters: queryParams);
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> createPurchase(Map<String, dynamic> purchaseData) async {
    try {
      final res = await _apiClient.post('/purchases', data: purchaseData);
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getPurchaseById(int id) async {
    try {
      final res = await _apiClient.get('/purchases/$id');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> updatePurchase(int id, Map<String, dynamic> data) async {
    try {
      final res = await _apiClient.put('/purchases/$id', data: data);
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> cancelPurchase(int id) async {
    try {
      final res = await _apiClient.delete('/purchases/$id');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getPurchaseItems(int id) async {
    try {
      final res = await _apiClient.get('/purchases/$id/items');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getPurchasePayments(int id) async {
    try {
      final res = await _apiClient.get('/purchases/$id/payments');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> processPurchaseReturn(int id, Map<String, dynamic> returnData) async {
    try {
      final res = await _apiClient.post('/purchases/$id/returns', data: returnData);
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
