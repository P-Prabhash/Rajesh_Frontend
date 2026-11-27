import '../../../../core/network/api_client.dart';

class CustomersApiService {
  final ApiClient _apiClient;

  CustomersApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<Map<String, dynamic>> getCustomers({Map<String, dynamic>? queryParams}) async {
    try {
      final res = await _apiClient.get('/customers', queryParameters: queryParams);
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getCustomerById(String id) async {
    try {
      final res = await _apiClient.get('/customers/$id');
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> addCustomer(Map<String, dynamic> customerData) async {
    try {
      final res = await _apiClient.post('/customers', data: customerData);
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> updateCustomer(String id, Map<String, dynamic> customerData) async {
    try {
      final res = await _apiClient.put('/customers/$id', data: customerData);
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> deactivateCustomer(String id) async {
    try {
      final res = await _apiClient.delete('/customers/$id');
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
