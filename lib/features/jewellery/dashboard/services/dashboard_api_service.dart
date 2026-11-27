import '../../../../core/network/api_client.dart';

class DashboardApiService {
  final ApiClient _apiClient;

  DashboardApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();
      
  Map<String, dynamic> _processResponse(dynamic data) {
    if (data is Map<String, dynamic>) {
      return {'success': true, 'data': data['data'] ?? data};
    }
    return {'success': true, 'data': data};
  }

  Future<Map<String, dynamic>> getOverview({String? period, String? from, String? to}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (period != null) queryParams['period'] = period;
      if (from != null) queryParams['from'] = from;
      if (to != null) queryParams['to'] = to;
      
      final res = await _apiClient.get('/dashboard/overview', queryParameters: queryParams);
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getSummary() async {
    try {
      final res = await _apiClient.get('/dashboard/summary');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
  
  Future<Map<String, dynamic>> getSalesOverview() async {
    try {
      final res = await _apiClient.get('/dashboard/sales-overview');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getPurchaseOverview() async {
    try {
      final res = await _apiClient.get('/dashboard/purchase-overview');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getInventoryOverview() async {
    try {
      final res = await _apiClient.get('/dashboard/inventory-overview');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getRecentTransactions() async {
    try {
      final res = await _apiClient.get('/dashboard/recent-transactions');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getQuickActions() async {
    try {
      final res = await _apiClient.get('/dashboard/quick-actions');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getNotifications() async {
    try {
      final res = await _apiClient.get('/dashboard/notifications');
      return _processResponse(res.data);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
