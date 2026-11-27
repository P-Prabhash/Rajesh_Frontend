import 'package:flutter/material.dart';
import '../../../core/services/api_service.dart';
import '../../../core/services/session_service.dart';
import '../../../core/utils/validators.dart';

class AuthProvider extends ChangeNotifier {
  final ApiService _apiService;
  final SessionService _sessionService;

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _rememberMe = false;
  bool _isLoading = false;
  bool _isAuthenticated = false;
  String? _selectedBusiness;

  String? _usernameError;
  String? _passwordError;
  String? _generalError;

  bool get isPasswordVisible => _isPasswordVisible;
  bool get rememberMe => _rememberMe;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  String? get selectedBusiness => _selectedBusiness;

  String? get usernameError => _usernameError;
  String? get passwordError => _passwordError;
  String? get generalError => _generalError;

  AuthProvider({
    ApiService? apiService,
    SessionService? sessionService,
  })  : _apiService = apiService ?? ApiService(),
        _sessionService = sessionService ?? SessionService() {
    _initSession();
  }

  Future<void> _initSession() async {
    final token = await _sessionService.getToken();
    if (token != null && token.isNotEmpty) {
      _isAuthenticated = true;
    }
    _selectedBusiness = await _sessionService.getSelectedBusiness();

    final creds = await _sessionService.getSavedCredentials();
    _rememberMe = creds['remember'] ?? false;
    if (_rememberMe && creds['username'] != null) {
      usernameController.text = creds['username'];
    }
    notifyListeners();
  }

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  void setRememberMe(bool? value) {
    _rememberMe = value ?? false;
    notifyListeners();
  }

  void clearErrors() {
    if (_usernameError != null || _passwordError != null || _generalError != null) {
      _usernameError = null;
      _passwordError = null;
      _generalError = null;
      notifyListeners();
    }
  }

  Future<bool> login() async {
    _usernameError = Validators.validateUsernameOrEmail(usernameController.text);
    _passwordError = Validators.validatePassword(passwordController.text);
    _generalError = null;

    if (_usernameError != null || _passwordError != null) {
      notifyListeners();
      return false;
    }

    _isLoading = true;
    notifyListeners();

    final result = await _apiService.login(
      username: usernameController.text.trim(),
      password: passwordController.text,
    );

    _isLoading = false;

    if (result['success'] == true) {
      _isAuthenticated = true;
      _selectedBusiness = null;
      await _sessionService.saveSelectedBusiness('');

      final data = result['data'];
      String? token;
      if (data is Map) {
        token = data['accessToken']?.toString() ??
            data['token']?.toString() ??
            data['access_token']?.toString();
      }
      if (token != null && token.isNotEmpty) {
        await _sessionService.saveToken(token);
      } else {
        await _sessionService.saveToken('admin_session_token');
      }

      await _sessionService.saveRememberMe(
        _rememberMe,
        usernameController.text.trim(),
      );

      notifyListeners();
      return true;
    } else {
      _isAuthenticated = false;
      _generalError = result['message']?.toString() ?? 'Invalid username/email or password.';
      notifyListeners();
      return false;
    }
  }

  Future<void> selectBusiness(String business) async {
    _selectedBusiness = business;
    await _sessionService.saveSelectedBusiness(business);
    notifyListeners();
  }

  /// Logout from a business panel -> Returns to business selection card screen
  /// Preserves the authenticated session!
  Future<void> logoutFromBusiness() async {
    _selectedBusiness = null;
    await _sessionService.saveSelectedBusiness('');
    notifyListeners();
  }

  /// Main Logout from business selection -> Clears token & session, returns to Login Screen
  Future<void> logoutMain() async {
    _isAuthenticated = false;
    _selectedBusiness = null;
    await _sessionService.clearSession();
    passwordController.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
