import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../customers/providers/customers_provider.dart';
import '../../dashboard/providers/jewellery_dashboard_provider.dart';
import '../../inventory/providers/inventory_provider.dart';
import '../providers/sales_provider.dart';
import '../widgets/sales_form.dart';

class CreateSaleScreen extends StatelessWidget {
  final VoidCallback onBack;

  const CreateSaleScreen({
    super.key,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesProvider>(context, listen: false);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Bar with Back Button
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                onPressed: onBack,
                tooltip: 'Back to Sales List',
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Create New Sale',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    'Enter customer and jewellery item details to generate a sales invoice.',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Main Form Card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.borderColor, width: 1.2),
              boxShadow: [
                BoxShadow(
                  color: AppColors.secondary.withValues(alpha: 0.08),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: SalesForm(
              onSubmit: (sale, printInvoice) async {
                final dashboardProvider = Provider.of<JewelleryDashboardProvider>(context, listen: false);
                final inventoryProvider = Provider.of<InventoryProvider>(context, listen: false);
                final customersProvider = Provider.of<CustomersProvider>(context, listen: false);

                final success = await provider.addSale(sale, onLiveUpdate: () {
                  dashboardProvider.fetchDashboardData();
                  inventoryProvider.fetchInventory();
                  customersProvider.fetchCustomers();
                });

                if (context.mounted) {
                  if (success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          printInvoice
                              ? 'Sale Invoice ${sale.invoiceNumber} created & sent to printer!'
                              : 'Sale Invoice ${sale.invoiceNumber} saved successfully!',
                        ),
                        backgroundColor: AppColors.success,
                      ),
                    );
                    onBack();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(provider.errorMessage ?? 'Failed to create sale.'),
                        backgroundColor: AppColors.danger,
                      ),
                    );
                  }
                }
              },
              onCancel: onBack,
            ),
          ),
        ],
      ),
    );
  }
}
