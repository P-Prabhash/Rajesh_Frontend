import 'package:go_router/go_router.dart';
import '../../features/authentication/providers/auth_provider.dart';
import '../../features/authentication/screens/forgot_password_screen.dart';
import '../../features/authentication/screens/login_screen.dart';
import '../../features/authentication/screens/otp_verification_screen.dart';
import '../../features/business_selection/screens/business_selection_screen.dart';
import '../../features/jewellery/backup/screens/backup_restore_screen.dart';
import '../../features/jewellery/billing/screens/billing_screen.dart';
import '../../features/jewellery/customers/screens/customer_details_screen.dart';
import '../../features/jewellery/customers/screens/customers_screen.dart';
import '../../features/jewellery/dashboard/screens/jewellery_dashboard_screen.dart';
import '../../features/jewellery/inventory/screens/inventory_details_screen.dart';
import '../../features/jewellery/inventory/screens/inventory_screen.dart';
import '../../features/jewellery/layout/jewellery_layout.dart';
import '../../features/jewellery/ledger/screens/central_ledger_screen.dart';
import '../../features/jewellery/notifications/screens/notifications_screen.dart';
import '../../features/jewellery/purchases/screens/purchases_screen.dart';
import '../../features/jewellery/reports/screens/reports_screen.dart';
import '../../features/jewellery/sales/screens/sales_screen.dart';
import '../../features/jewellery/settings/screens/admin_profile_screen.dart';
import '../../features/jewellery/settings/screens/settings_screen.dart';
import '../../features/jewellery/staff/screens/staff_screen.dart';
import '../../features/jewellery/suppliers/screens/suppliers_screen.dart';
import '../../features/pawn/dashboard/screens/pawn_dashboard_screen.dart';
import '../../features/pawn/screens/pawn_create_loan_screen.dart';
import '../../features/pawn/screens/pawn_loan_closure_screen.dart';
import '../../features/pawn/screens/pawn_loan_payment_screen.dart';

class AppRouter {
  static const String login = '/login';
  static const String otpVerification = '/otp-verification';
  static const String forgotPassword = '/forgot-password';
  static const String businessSelection = '/business-selection';

  // Jewellery Module Routes
  static const String jewelleryDashboard = '/jewellery/dashboard';
  static const String jewellerySales = '/jewellery/sales';
  static const String jewelleryPurchases = '/jewellery/purchases';
  static const String jewelleryInventory = '/jewellery/inventory';
  static const String jewelleryCustomers = '/jewellery/customers';
  static const String jewellerySuppliers = '/jewellery/suppliers';
  static const String jewelleryBilling = '/jewellery/billing';
  static const String jewelleryReports = '/jewellery/reports';
  static const String jewelleryStaff = '/jewellery/staff';
  static const String jewellerySettings = '/jewellery/settings';
  static const String jewelleryProfile = '/jewellery/profile';
  static const String jewelleryCustomerProfile = '/jewellery/customer-profile';
  static const String jewelleryItemDetails = '/jewellery/item-details';
  static const String jewelleryLedger = '/jewellery/central-ledger';
  static const String jewelleryBackup = '/jewellery/backup-restore';
  static const String jewelleryNotifications = '/jewellery/notifications';

  // Pawn Module Routes
  static const String pawnDashboard = '/pawn/dashboard';
  static const String pawnCreateLoan = '/pawn/create-loan';
  static const String pawnLoanPayment = '/pawn/loan-payment';
  static const String pawnLoanClosure = '/pawn/loan-closure';

  static GoRouter createRouter(AuthProvider authProvider) {
    return GoRouter(
      initialLocation: login,
      refreshListenable: authProvider,
      redirect: (context, state) {
        final isAuthenticated = authProvider.isAuthenticated;
        final selectedBusiness = authProvider.selectedBusiness;
        final isLoggingIn = state.matchedLocation == login;
        final isOtp = state.matchedLocation == otpVerification;
        final isForgotPassword = state.matchedLocation == forgotPassword;

        if (!isAuthenticated) {
          if (isForgotPassword || isOtp) return null;
          return isLoggingIn ? null : login;
        }

        if (isAuthenticated && isLoggingIn) {
          if (selectedBusiness == 'jewellery') return jewelleryDashboard;
          if (selectedBusiness == 'pawn') return pawnDashboard;
          return businessSelection;
        }

        if (isAuthenticated && state.matchedLocation == businessSelection) {
          if (selectedBusiness == 'jewellery') return jewelleryDashboard;
          if (selectedBusiness == 'pawn') return pawnDashboard;
          return null;
        }

        return null;
      },
      routes: [
        GoRoute(
          path: login,
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: otpVerification,
          builder: (context, state) => const OtpVerificationScreen(),
        ),
        GoRoute(
          path: forgotPassword,
          builder: (context, state) => const ForgotPasswordScreen(),
        ),
        GoRoute(
          path: businessSelection,
          builder: (context, state) => const BusinessSelectionScreen(),
        ),

        // Persistent ShellRoute for Jewellery Module
        ShellRoute(
          builder: (context, state, child) {
            final loc = state.matchedLocation;
            int selectedIndex = 0;
            if (loc == jewellerySales) selectedIndex = 1;
            else if (loc == jewelleryPurchases) selectedIndex = 2;
            else if (loc == jewelleryInventory) selectedIndex = 3;
            else if (loc == jewelleryCustomers) selectedIndex = 4;
            else if (loc == jewellerySuppliers) selectedIndex = 5;
            else if (loc == jewelleryBilling) selectedIndex = 6;
            else if (loc == pawnDashboard || loc.contains('/pawn/')) selectedIndex = 7;
            else if (loc == jewelleryLedger) selectedIndex = 8;
            else if (loc == jewelleryReports) selectedIndex = 9;
            else if (loc == jewelleryStaff) selectedIndex = 10;
            else if (loc == jewellerySettings || loc == jewelleryProfile) selectedIndex = 11;
            else if (loc == jewelleryBackup) selectedIndex = 12;

            return JewelleryLayout(
              selectedIndex: selectedIndex,
              onItemSelected: (index) {
                if (index == 0) context.go(jewelleryDashboard);
                if (index == 1) context.go(jewellerySales);
                if (index == 2) context.go(jewelleryPurchases);
                if (index == 3) context.go(jewelleryInventory);
                if (index == 4) context.go(jewelleryCustomers);
                if (index == 5) context.go(jewellerySuppliers);
                if (index == 6) context.go(jewelleryBilling);
                if (index == 7) context.go(pawnDashboard);
                if (index == 8) context.go(jewelleryLedger);
                if (index == 9) context.go(jewelleryReports);
                if (index == 10) context.go(jewelleryStaff);
                if (index == 11) context.go(jewellerySettings);
                if (index == 12) context.go(jewelleryBackup);
              },
              child: child,
            );
          },
          routes: [
            GoRoute(
              path: jewelleryDashboard,
              builder: (context, state) => const JewelleryDashboardScreen(),
            ),
            GoRoute(
              path: jewellerySales,
              builder: (context, state) => const SalesScreen(),
            ),
            GoRoute(
              path: jewelleryPurchases,
              builder: (context, state) => const PurchasesScreen(),
            ),
            GoRoute(
              path: jewelleryInventory,
              builder: (context, state) => const InventoryScreen(),
            ),
            GoRoute(
              path: jewelleryCustomers,
              builder: (context, state) => const CustomersScreen(),
            ),
            GoRoute(
              path: jewellerySuppliers,
              builder: (context, state) => const SuppliersScreen(),
            ),
            GoRoute(
              path: jewelleryBilling,
              builder: (context, state) => const BillingScreen(),
            ),
            GoRoute(
              path: jewelleryReports,
              builder: (context, state) => const ReportsScreen(),
            ),
            GoRoute(
              path: jewelleryStaff,
              builder: (context, state) => const StaffScreen(),
            ),
            GoRoute(
              path: jewellerySettings,
              builder: (context, state) => const SettingsScreen(),
            ),
            GoRoute(
              path: jewelleryProfile,
              builder: (context, state) => const AdminProfileScreen(),
            ),
            GoRoute(
              path: jewelleryLedger,
              builder: (context, state) => const CentralLedgerScreen(),
            ),
            GoRoute(
              path: jewelleryBackup,
              builder: (context, state) => const BackupRestoreScreen(),
            ),
            GoRoute(
              path: jewelleryNotifications,
              builder: (context, state) => const NotificationsScreen(),
            ),
          ],
        ),

        // Pawn Module Shell & Routes
        GoRoute(
          path: pawnDashboard,
          builder: (context, state) => const PawnDashboardScreen(),
        ),
        GoRoute(
          path: pawnCreateLoan,
          builder: (context, state) => const PawnCreateLoanScreen(),
        ),
        GoRoute(
          path: pawnLoanPayment,
          builder: (context, state) => const PawnLoanPaymentScreen(),
        ),
        GoRoute(
          path: pawnLoanClosure,
          builder: (context, state) => const PawnLoanClosureScreen(),
        ),
      ],
    );
  }
}
