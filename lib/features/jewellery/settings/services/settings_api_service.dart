import '../../../../core/network/api_client.dart';

class SettingsApiService {
  final ApiClient _apiClient;

  SettingsApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<Map<String, dynamic>> getSettings() async {
    try {
      final res = await _apiClient.get('/settings');
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> updateSettings(Map<String, dynamic> data) async {
    try {
      final res = await _apiClient.put('/settings', data: data);
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> getAccountSettings() async {
    try {
      final res = await _apiClient.get('/settings/account');
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> updateAccountSettings(Map<String, dynamic> data) async {
    try {
      final res = await _apiClient.put('/settings/account', data: data);
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> changePassword(Map<String, dynamic> data) async {
    try {
      final res = await _apiClient.put('/settings/password', data: data);
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> changeUsername(Map<String, dynamic> data) async {
    try {
      final res = await _apiClient.put('/settings/username', data: data);
      return {'success': true, 'data': res.data};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
