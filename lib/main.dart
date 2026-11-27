import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'features/authentication/providers/auth_provider.dart';
import 'features/jewellery/billing/providers/billing_provider.dart';
import 'features/jewellery/customers/providers/customers_provider.dart';
import 'features/jewellery/dashboard/providers/jewellery_dashboard_provider.dart';
import 'features/jewellery/inventory/providers/inventory_provider.dart';
import 'features/jewellery/notifications/providers/notifications_provider.dart';
import 'features/jewellery/payments/providers/payments_provider.dart';
import 'features/jewellery/purchases/providers/purchases_provider.dart';
import 'features/jewellery/reports/providers/reports_provider.dart';
import 'features/jewellery/sales/providers/sales_provider.dart';
import 'features/jewellery/settings/providers/settings_provider.dart';
import 'features/jewellery/suppliers/providers/suppliers_provider.dart';
import 'features/jewellery/users/providers/users_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => JewelleryDashboardProvider()),
        ChangeNotifierProvider(create: (_) => SalesProvider()),
        ChangeNotifierProvider(create: (_) => PurchasesProvider()),
        ChangeNotifierProvider(create: (_) => InventoryProvider()),
        ChangeNotifierProvider(create: (_) => CustomersProvider()),
        ChangeNotifierProvider(create: (_) => SuppliersProvider()),
        ChangeNotifierProvider(create: (_) => BillingProvider()),
        ChangeNotifierProvider(create: (_) => PaymentsProvider()),
        ChangeNotifierProvider(create: (_) => ReportsProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => NotificationsProvider()),
        ChangeNotifierProvider(create: (_) => UsersProvider()),
      ],
      child: const RajeshGoldPawnApp(),
    ),
  );
}
