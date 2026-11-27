import 'package:flutter/material.dart';
import '../services/users_api_service.dart';

class UsersProvider extends ChangeNotifier {
  final UsersApiService _apiService;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  UsersProvider({UsersApiService? apiService})
      : _apiService = apiService ?? UsersApiService();
}
