import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../dashboard/providers/jewellery_dashboard_provider.dart';
import '../providers/inventory_provider.dart';
import '../widgets/inventory_item_form.dart';

class AddInventoryScreen extends StatelessWidget {
  final VoidCallback onBack;

  const AddInventoryScreen({
    super.key,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<InventoryProvider>(context, listen: false);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                onPressed: onBack,
                tooltip: 'Back to Inventory List',
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Add Inventory Item', style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  Text('Register new gold or silver jewellery items into inventory stock.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),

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
            child: InventoryItemForm(
              onSubmit: (item, addAnother) async {
                final dashboardProvider = Provider.of<JewelleryDashboardProvider>(context, listen: false);
                await provider.addItem(item, onLiveUpdate: () {
                  dashboardProvider.fetchDashboardData();
                });
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Item ${item.itemCode} (${item.itemName}) saved to inventory!'),
                      backgroundColor: AppColors.success,
                    ),
                  );
                  if (!addAnother) {
                    onBack();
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
