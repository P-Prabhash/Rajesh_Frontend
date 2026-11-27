import '../../../../core/network/api_client.dart';

class NotificationsApiService {
  final ApiClient _apiClient;

  NotificationsApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<Map<String, dynamic>> getNotifications() async {
    try {
      final res = await _apiClient.get('/notifications');
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
