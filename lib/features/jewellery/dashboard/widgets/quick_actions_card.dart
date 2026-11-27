import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/asset_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/jewellery_dashboard_provider.dart';
import 'quick_action_item.dart';

class QuickActionsCard extends StatelessWidget {
  final Function(String actionName)? onActionTap;

  const QuickActionsCard({
    super.key,
    this.onActionTap,
  });

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'point_of_sale':
        return Icons.point_of_sale;
      case 'shopping_bag':
        return Icons.shopping_bag_outlined;
      case 'inventory':
        return Icons.inventory_2_outlined;
      case 'person_add':
        return Icons.person_add_outlined;
      case 'payments':
        return Icons.receipt_long_outlined;
      case 'bar_chart':
        return Icons.bar_chart;
      default:
        return Icons.dashboard;
    }
  }

  String _getSvgPath(String iconName) {
    switch (iconName) {
      case 'point_of_sale':
        return AssetConstants.actionCreateInvoice;
      case 'shopping_bag':
        return AssetConstants.actionMetalPurchase;
      case 'inventory':
        return AssetConstants.actionUpdateInventory;
      case 'person_add':
        return AssetConstants.actionAddCustomer;
      case 'payments':
        return AssetConstants.actionReceivePayment;
      case 'bar_chart':
        return AssetConstants.actionReports;
      default:
        return AssetConstants.actionCreateInvoice;
    }
  }

  void _handleNavigation(BuildContext context, String actionLabel, String? route) {
    final labelLower = actionLabel.toLowerCase();
    if (labelLower.contains('report') || labelLower.contains('loan') || labelLower.contains('pawn')) {
      context.go('/pawn/dashboard');
    } else if (labelLower.contains('sale') || labelLower.contains('invoice')) {
      context.go('/jewellery/sales');
    } else if (labelLower.contains('purchase')) {
      context.go('/jewellery/purchases');
    } else if (labelLower.contains('inventory') || labelLower.contains('stock')) {
      context.go('/jewellery/inventory');
    } else if (labelLower.contains('customer')) {
      context.go('/jewellery/customers');
    } else if (labelLower.contains('payment') || labelLower.contains('billing')) {
      context.go('/jewellery/billing');
    } else {
      context.go('/pawn/dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<JewelleryDashboardProvider>(
      builder: (context, provider, child) {
        final quickActions = provider.quickActions;

        return Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.borderColor, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Quick Actions',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.borderColor),
                    ),
                    child: Text(
                      'Shortcuts',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Grid Shortcuts
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.25,
                children: quickActions.isEmpty 
                  ? [
                      QuickActionItem(
                        label: 'Create Sale Invoice',
                        iconSvgPath: AssetConstants.actionCreateInvoice,
                        fallbackIcon: Icons.add_shopping_cart,
                        onTap: () => _handleNavigation(context, 'Create Sale Invoice', '/jewellery/sales'),
                      ),
                      QuickActionItem(
                        label: 'Record Metal Purchase',
                        iconSvgPath: AssetConstants.actionMetalPurchase,
                        fallbackIcon: Icons.shopping_bag_outlined,
                        onTap: () => _handleNavigation(context, 'Record Metal Purchase', '/jewellery/purchases'),
                      ),
                      QuickActionItem(
                        label: 'Update Inventory',
                        iconSvgPath: AssetConstants.actionUpdateInventory,
                        fallbackIcon: Icons.diamond_outlined,
                        onTap: () => _handleNavigation(context, 'Update Inventory', '/jewellery/inventory'),
                      ),
                      QuickActionItem(
                        label: 'Add New Customer',
                        iconSvgPath: AssetConstants.actionAddCustomer,
                        fallbackIcon: Icons.person_add_outlined,
                        onTap: () => _handleNavigation(context, 'Add New Customer', '/jewellery/customers'),
                      ),
                      QuickActionItem(
                        label: 'Receive Payment',
                        iconSvgPath: AssetConstants.actionReceivePayment,
                        fallbackIcon: Icons.payments_outlined,
                        onTap: () => _handleNavigation(context, 'Receive Payment', '/jewellery/billing'),
                      ),
                      QuickActionItem(
                        label: 'Reports',
                        iconSvgPath: AssetConstants.reportsIcon,
                        fallbackIcon: Icons.bar_chart,
                        onTap: () => _handleNavigation(context, 'Reports', '/pawn/dashboard'),
                      ),
                    ]
                  : quickActions.map((action) {
                      final label = action['label']?.toString() ?? 'Action';
                      final route = action['route']?.toString();
                      final iconName = action['icon']?.toString() ?? '';

                      return QuickActionItem(
                        label: label,
                        iconSvgPath: _getSvgPath(iconName),
                        fallbackIcon: _getIconData(iconName),
                        onTap: () {
                          if (onActionTap != null) {
                            onActionTap!(label);
                          } else {
                            _handleNavigation(context, label, route);
                          }
                        },
                      );
                    }).toList(),
              ),
            ],
          ),
        );
      }
    );
  }
}
