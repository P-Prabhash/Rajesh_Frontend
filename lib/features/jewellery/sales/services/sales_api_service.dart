import '../../../../core/network/api_client.dart';

class SalesApiService {
  final ApiClient _apiClient;

  SalesApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Map<String, dynamic> _processResponse(dynamic data) {
    if (data is Map<String, dynamic>) {
      return {'success': true, 'data': data['data'] ?? data, 'pagination': data['pagination']};
    }
    return {'success': true, 'data': data};
  }

  Future<Map<String, dynamic>> getSales({Map<String, dynamic>? queryParams}) async {
    try {
      final res = await _apiClient.get('/sales', queryParameters: queryParams);
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> createSale(Map<String, dynamic> saleData) async {
    try {
      final res = await _apiClient.post('/sales', data: saleData);
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
  
  Future<Map<String, dynamic>> getSummary() async {
    try {
      final res = await _apiClient.get('/sales/summary');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getSaleById(int id) async {
    try {
      final res = await _apiClient.get('/sales/$id');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> updateSale(int id, Map<String, dynamic> data) async {
    try {
      final res = await _apiClient.put('/sales/$id', data: data);
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> cancelSale(int id) async {
    try {
      final res = await _apiClient.delete('/sales/$id');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getSaleItems(int id) async {
    try {
      final res = await _apiClient.get('/sales/$id/items');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getSalePayments(int id) async {
    try {
      final res = await _apiClient.get('/sales/$id/payments');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> processSaleReturn(int id, Map<String, dynamic> returnData) async {
    try {
      final res = await _apiClient.post('/sales/$id/returns', data: returnData);
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
