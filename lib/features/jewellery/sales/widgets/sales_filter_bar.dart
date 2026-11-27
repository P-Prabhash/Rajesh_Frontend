import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/sales_provider.dart';

class SalesFilterBar extends StatelessWidget {
  const SalesFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesProvider>(
      builder: (context, provider, child) {
        return Wrap(
          spacing: 12,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            // Date Filter Dropdown
            _buildDropdown(
              label: 'Date',
              value: provider.dateFilter,
              items: ['Today', 'Yesterday', 'This Week', 'This Month', 'This Year'],
              onChanged: (val) => provider.setDateFilter(val),
            ),

            // Type Filter Dropdown
            _buildDropdown(
              label: 'Type',
              value: provider.typeFilter,
              items: ['All', 'Gold Sale', 'Silver Sale'],
              onChanged: (val) => provider.setTypeFilter(val),
            ),

            // Status Filter Dropdown
            _buildDropdown(
              label: 'Status',
              value: provider.statusFilter,
              items: ['All', 'Paid', 'Partial', 'Pending'],
              onChanged: (val) => provider.setStatusFilter(val),
            ),

            // Payment Mode Filter Dropdown
            _buildDropdown(
              label: 'Mode',
              value: provider.paymentModeFilter,
              items: ['All', 'Cash', 'UPI', 'Card', 'Bank Transfer'],
              onChanged: (val) => provider.setPaymentModeFilter(val),
            ),

            // Reset Filters Button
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
      padding: const EdgeInsets.symmetric(horizontal: 12),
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
