import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/purchases_provider.dart';

class PurchaseFilterBar extends StatelessWidget {
  const PurchaseFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PurchasesProvider>(
      builder: (context, provider, child) {
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            // Date Filter
            _buildDropdown(
              label: 'Date',
              value: provider.dateFilter,
              items: ['Today', 'Yesterday', 'This Week', 'This Month', 'This Year'],
              onChanged: (val) => provider.setDateFilter(val),
            ),

            // Purchase Type Filter
            _buildDropdown(
              label: 'Purchase Type',
              value: provider.purchaseTypeFilter,
              items: ['All', 'Gold Purchase', 'Silver Purchase'],
              onChanged: (val) => provider.setPurchaseTypeFilter(val),
            ),

            // Metal Type Filter
            _buildDropdown(
              label: 'Metal',
              value: provider.metalTypeFilter,
              items: ['All', 'Gold', 'Silver'],
              onChanged: (val) => provider.setMetalTypeFilter(val),
            ),

            // Status Filter
            _buildDropdown(
              label: 'Status',
              value: provider.paymentStatusFilter,
              items: ['All', 'Paid', 'Partial', 'Pending'],
              onChanged: (val) => provider.setPaymentStatusFilter(val),
            ),

            // Mode Filter
            _buildDropdown(
              label: 'Mode',
              value: provider.paymentModeFilter,
              items: ['All', 'Cash', 'UPI', 'Card', 'Bank Transfer'],
              onChanged: (val) => provider.setPaymentModeFilter(val),
            ),

            // Reset Button
            TextButton.icon(
              onPressed: () => provider.resetFilters(),
              icon: const Icon(Icons.rotate_left, size: 16, color: AppColors.primary),
              label: Text(
                'Reset Filters',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String> onChanged,
  }) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderColor, width: 1.2),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.textSecondary, size: 18),
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
          onChanged: (val) {
            if (val != null) onChanged(val);
          },
          items: items
              .map((item) => DropdownMenuItem(
                    value: item,
                    child: Text(item == 'All' ? 'All $label' : item),
                  ))
              .toList(),
        ),
      ),
    );
  }
}
