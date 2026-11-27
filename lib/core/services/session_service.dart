import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

class SessionService {
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: AppConstants.keyAuthToken, value: token);
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: AppConstants.keyAuthToken);
  }

  Future<void> deleteToken() async {
    await _secureStorage.delete(key: AppConstants.keyAuthToken);
  }

  Future<void> saveSelectedBusiness(String business) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.keySelectedBusiness, business);
  }

  Future<String?> getSelectedBusiness() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.keySelectedBusiness);
  }

  Future<void> saveRememberMe(bool remember, String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyRememberMe, remember);
    if (remember) {
      await prefs.setString(AppConstants.keySavedUsername, username);
    } else {
      await prefs.remove(AppConstants.keySavedUsername);
    }
  }

  Future<Map<String, dynamic>> getSavedCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    final remember = prefs.getBool(AppConstants.keyRememberMe) ?? false;
    final username = prefs.getString(AppConstants.keySavedUsername) ?? '';
    return {
      'remember': remember,
      'username': username,
    };
  }

  Future<void> clearSession() async {
    await deleteToken();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.keySelectedBusiness);
  }
}
