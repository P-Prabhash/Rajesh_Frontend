import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';

class SupplierHeader extends StatelessWidget {
  final VoidCallback onAddSupplierPressed;
  final VoidCallback onExportPressed;

  const SupplierHeader({
    super.key,
    required this.onAddSupplierPressed,
    required this.onExportPressed,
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
                'Supplier Management',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Manage your jewellery suppliers, purchases and payment transactions.',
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
              onPressed: onExportPressed,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.borderColor, width: 1.2),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              icon: const Icon(Icons.download, size: 18, color: AppColors.primary),
              label: Text(
                'Export Suppliers',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
            ),
            const SizedBox(width: 12),
            GoldGradientButton(
              text: '+ Add Supplier',
              width: 160,
              height: 44,
              onPressed: onAddSupplierPressed,
            ),
          ],
        ),
      ],
    );
  }
}
