import 'package:flutter/material.dart';
import '../services/notifications_api_service.dart';

class NotificationsProvider extends ChangeNotifier {
  final NotificationsApiService _apiService;

  bool _isLoading = false;
  int _unreadCount = 0;

  bool get isLoading => _isLoading;
  int get unreadCount => _unreadCount;

  NotificationsProvider({NotificationsApiService? apiService})
      : _apiService = apiService ?? NotificationsApiService();
}
