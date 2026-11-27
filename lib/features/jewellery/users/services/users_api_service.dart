import '../../../../core/network/api_client.dart';

class UsersApiService {
  final ApiClient _apiClient;

  UsersApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<Map<String, dynamic>> getUsers() async {
    try {
      final res = await _apiClient.get('/users');
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
