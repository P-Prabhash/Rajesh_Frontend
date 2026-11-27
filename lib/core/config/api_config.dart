import 'package:flutter/foundation.dart';

class ApiConfig {
  static String get baseUrl {
    const customUrl = String.fromEnvironment('API_BASE_URL');
    if (customUrl.isNotEmpty) return customUrl;

    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:5000';
    }
    return 'http://localhost:5000';
  }

  static const String apiPrefix = '/api';
  static String get apiBaseUrl => '$baseUrl$apiPrefix';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  // Auth Endpoints
  static const String loginEndpoint = '/auth/login';
  static const String logoutEndpoint = '/auth/logout';
  static const String refreshEndpoint = '/auth/refresh';
  static const String meEndpoint = '/auth/me';

  // Dashboard Endpoints
  static const String jewellerySummaryEndpoint = '/jewellery/summary';
  static const String dashboardOverviewEndpoint = '/dashboard/overview';
  static const String dashboardSalesOverviewEndpoint = '/dashboard/sales-overview';
  static const String dashboardRecentTransactionsEndpoint = '/dashboard/recent-transactions';

  // Sales Endpoints
  static const String salesEndpoint = '/sales';
  static const String salesSummaryEndpoint = '/sales/summary';
  static const String salesSearchEndpoint = '/sales/search';

  // Purchases Endpoints
  static const String purchasesEndpoint = '/purchases';
  static const String purchasesSummaryEndpoint = '/purchases/summary';

  // Inventory Endpoints
  static const String inventoryEndpoint = '/inventory';
  static const String inventoryGoldEndpoint = '/inventory/gold';
  static const String inventorySilverEndpoint = '/inventory/silver';
  static const String stockMovementsEndpoint = '/inventory/stock-movements';
  static const String stockAdjustmentsEndpoint = '/inventory/stock-adjustments';

  // Customers & Suppliers
  static const String customersEndpoint = '/customers';
  static const String suppliersEndpoint = '/suppliers';

  // Billing & Payments
  static const String billingEndpoint = '/billing/invoices';
  static const String paymentsEndpoint = '/payments';

  // Reports, Settings, Notifications & Users
  static const String reportsEndpoint = '/reports/dashboard';
  static const String settingsEndpoint = '/settings';
  static const String notificationsEndpoint = '/notifications';
  static const String usersEndpoint = '/users';
}
