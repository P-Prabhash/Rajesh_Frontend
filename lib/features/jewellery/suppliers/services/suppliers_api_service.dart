import '../../../../core/network/api_client.dart';

class SuppliersApiService {
  final ApiClient _apiClient;

  SuppliersApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<Map<String, dynamic>> getSuppliers({Map<String, dynamic>? queryParams}) async {
    try {
      final res = await _apiClient.get('/suppliers', queryParameters: queryParams);
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getSupplierById(String id) async {
    try {
      final res = await _apiClient.get('/suppliers/$id');
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> addSupplier(Map<String, dynamic> supplierData) async {
    try {
      final res = await _apiClient.post('/suppliers', data: supplierData);
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> updateSupplier(String id, Map<String, dynamic> supplierData) async {
    try {
      final res = await _apiClient.put('/suppliers/$id', data: supplierData);
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> deactivateSupplier(String id) async {
    try {
      final res = await _apiClient.delete('/suppliers/$id');
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
