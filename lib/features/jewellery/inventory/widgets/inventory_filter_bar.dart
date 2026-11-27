import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/inventory_provider.dart';

class InventoryFilterBar extends StatelessWidget {
  const InventoryFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<InventoryProvider>(
      builder: (context, provider, child) {
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            // Metal Filter
            _buildDropdown(
              label: 'Metal',
              value: provider.metalFilter,
              items: ['All', 'Gold', 'Silver'],
              onChanged: (val) => provider.setMetalFilter(val),
            ),

            // Category Filter
            _buildDropdown(
              label: 'Category',
              value: provider.categoryFilter,
              items: ['All', 'Rings', 'Chains', 'Necklaces', 'Bangles', 'Bracelets', 'Earrings', 'Pendants', 'Coins', 'Other'],
              onChanged: (val) => provider.setCategoryFilter(val),
            ),

            // Purity Filter
            _buildDropdown(
              label: 'Purity',
              value: provider.purityFilter,
              items: ['All', '24K', '22K', '18K', '14K', '92.5 Silver'],
              onChanged: (val) => provider.setPurityFilter(val),
            ),

            // Stock Status Filter
            _buildDropdown(
              label: 'Status',
              value: provider.statusFilter,
              items: ['All', 'In Stock', 'Low Stock', 'Out of Stock'],
              onChanged: (val) => provider.setStatusFilter(val),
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
