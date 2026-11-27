import 'package:flutter/material.dart';
import '../models/settings_model.dart';
import '../services/settings_api_service.dart';

class SettingsProvider extends ChangeNotifier {
  final SettingsApiService _apiService;

  bool _isLoading = false;
  String? _errorMessage;
  SettingsModel _settings = SettingsModel();
  AccountModel _account = AccountModel();

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  SettingsModel get settings => _settings;
  AccountModel get account => _account;

  // Backwards compatibility getters
  String get businessName => _settings.businessName;
  String get currency => '${_settings.currencyCode} (${_settings.currencySymbol})';

  SettingsProvider({SettingsApiService? apiService})
      : _apiService = apiService ?? SettingsApiService() {
    fetchAllSettings();
  }

  Future<void> fetchAllSettings() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await Future.wait([
        fetchSettings(),
        fetchAccountSettings(),
      ]);
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchSettings() async {
    try {
      final res = await _apiService.getSettings();
      if (res['success'] == true && res['data'] != null) {
        final payload = res['data'];
        final data = payload['data'] ?? payload;
        _settings = SettingsModel.fromJson(data as Map<String, dynamic>);
      }
    } catch (e) {
      _errorMessage = e.toString();
    }
  }

  Future<void> fetchAccountSettings() async {
    try {
      final res = await _apiService.getAccountSettings();
      if (res['success'] == true && res['data'] != null) {
        final payload = res['data'];
        final data = payload['data'] ?? payload;
        _account = AccountModel.fromJson(data as Map<String, dynamic>);
      }
    } catch (e) {
      _errorMessage = e.toString();
    }
  }

  Future<bool> updateSettings(SettingsModel newSettings) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.updateSettings(newSettings.toJson());
      if (res['success'] == true) {
        await fetchSettings();
        return true;
      }
      _errorMessage = res['message']?.toString() ?? 'Failed to update system settings.';
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateAccountSettings(AccountModel newAccount) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.updateAccountSettings(newAccount.toJson());
      if (res['success'] == true) {
        await fetchAccountSettings();
        return true;
      }
      _errorMessage = res['message']?.toString() ?? 'Failed to update account profile.';
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.changePassword({
        'currentPassword': currentPassword,
        'newPassword': newPassword,
        'confirmPassword': confirmPassword,
      });

      if (res['success'] == true) {
        return true;
      }
      _errorMessage = res['message']?.toString() ?? 'Failed to change password.';
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> changeUsername({
    required String newUsername,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiService.changeUsername({
        'newUsername': newUsername,
        'password': password,
      });

      if (res['success'] == true) {
        await fetchAccountSettings();
        return true;
      }
      _errorMessage = res['message']?.toString() ?? 'Failed to update username.';
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
