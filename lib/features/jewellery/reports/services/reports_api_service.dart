import '../../../../core/network/api_client.dart';

class ReportsApiService {
  final ApiClient _apiClient;

  ReportsApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<Map<String, dynamic>> getReportsSummary({Map<String, dynamic>? queryParams}) async {
    try {
      final res = await _apiClient.get('/reports/summary', queryParameters: queryParams);
      return {'success': true, 'data': res.data};
    } catch (_) {
      try {
        final res = await _apiClient.get('/reports/dashboard', queryParameters: queryParams);
        return {'success': true, 'data': res.data};
      } catch (e) {
        return {'success': false, 'message': e.toString()};
      }
    }
  }

  Future<Map<String, dynamic>> getReportData(String endpoint, {Map<String, dynamic>? queryParams}) async {
    try {
      final res = await _apiClient.get('/reports/$endpoint', queryParameters: queryParams);
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
