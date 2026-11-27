import '../../../../core/network/api_client.dart';

class PaymentsApiService {
  final ApiClient _apiClient;

  PaymentsApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<Map<String, dynamic>> getPayments({Map<String, dynamic>? queryParams}) async {
    try {
      final res = await _apiClient.get('/payments', queryParameters: queryParams);
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
