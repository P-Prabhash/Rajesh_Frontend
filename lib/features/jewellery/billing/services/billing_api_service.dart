import '../../../../core/network/api_client.dart';

class BillingApiService {
  final ApiClient _apiClient;

  BillingApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<Map<String, dynamic>> getInvoices({Map<String, dynamic>? queryParams}) async {
    try {
      final res = await _apiClient.get('/billing/invoices', queryParameters: queryParams);
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getInvoiceById(String id) async {
    try {
      final res = await _apiClient.get('/billing/invoices/$id');
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> cancelInvoice(String id) async {
    try {
      final res = await _apiClient.post('/billing/invoices/$id/cancel');
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getInvoiceSettings() async {
    try {
      final res = await _apiClient.get('/billing/invoice-settings');
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> updateInvoiceSettings(Map<String, dynamic> settingsData) async {
    try {
      final res = await _apiClient.put('/billing/invoice-settings', data: settingsData);
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
