import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';

class InventoryHeader extends StatelessWidget {
  final VoidCallback onAddItemPressed;
  final VoidCallback onStockMovementPressed;

  const InventoryHeader({
    super.key,
    required this.onAddItemPressed,
    required this.onStockMovementPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Title & Subtitle
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Inventory Management',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Manage gold, silver, jewellery items and available stock.',
                style: GoogleFonts.poppins(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),

        // Action Buttons Row
        Row(
          children: [
            OutlinedButton.icon(
              onPressed: onStockMovementPressed,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.borderColor, width: 1.2),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              icon: const Icon(Icons.swap_vert, size: 18, color: AppColors.primary),
              label: Text(
                'Stock Movement',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
            ),
            const SizedBox(width: 12),
            GoldGradientButton(
              text: '+ Add Item',
              width: 140,
              height: 44,
              onPressed: onAddItemPressed,
            ),
          ],
        ),
      ],
    );
  }
}
