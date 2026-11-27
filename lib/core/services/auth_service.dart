import '../config/api_config.dart';
import '../network/api_client.dart';
import '../storage/token_storage.dart';

class AuthService {
  final ApiClient _apiClient;
  final TokenStorage _tokenStorage;

  AuthService({ApiClient? apiClient, TokenStorage? tokenStorage})
      : _apiClient = apiClient ?? ApiClient(),
        _tokenStorage = tokenStorage ?? TokenStorage();

  Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    try {
      final res = await _apiClient.post(
        ApiConfig.loginEndpoint,
        data: {
          'identifier': username,
          'username': username,
          'email': username.contains('@') ? username : '$username@rajeshjewellery.com',
          'password': password,
        },
      );

      final data = res.data;
      if (data is Map<String, dynamic>) {
        final payload = data['data'] ?? data;
        final accessToken = payload['accessToken'] ?? payload['token'] ?? payload['access_token'];
        final refreshToken = payload['refreshToken'] ?? payload['refresh_token'];

        if (accessToken != null) {
          await _tokenStorage.saveTokens(
            accessToken: accessToken.toString(),
            refreshToken: refreshToken?.toString(),
          );
        }

        return {
          'success': true,
          'message': data['message'] ?? 'Authentication successful.',
          'data': payload,
        };
      }
      return {'success': true, 'data': data};
    } catch (e) {
      return {
        'success': false,
        'message': e.toString().replaceAll('ApiException: ', ''),
      };
    }
  }

  Future<void> logout() async {
    try {
      await _apiClient.post(ApiConfig.logoutEndpoint);
    } catch (_) {}
    await _tokenStorage.clearTokens();
  }
}
