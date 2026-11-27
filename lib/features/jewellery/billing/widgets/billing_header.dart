import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';

class BillingHeader extends StatelessWidget {
  final VoidCallback onCreateInvoicePressed;
  final VoidCallback onExportPressed;
  final VoidCallback onSettingsPressed;

  const BillingHeader({
    super.key,
    required this.onCreateInvoicePressed,
    required this.onExportPressed,
    required this.onSettingsPressed,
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
                'Billing Management',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Manage jewellery invoices, billing records, payments and invoice history.',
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
              onPressed: onSettingsPressed,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.borderColor, width: 1.2),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
              icon: const Icon(Icons.settings_outlined, size: 18, color: AppColors.primary),
              label: Text(
                'Invoice Settings',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
            ),
            const SizedBox(width: 10),
            OutlinedButton.icon(
              onPressed: onExportPressed,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.borderColor, width: 1.2),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
              icon: const Icon(Icons.download, size: 18, color: AppColors.primary),
              label: Text(
                'Export',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
            ),
            const SizedBox(width: 10),
            GoldGradientButton(
              text: '+ New Sale / Invoice',
              width: 180,
              height: 44,
              onPressed: onCreateInvoicePressed,
            ),
          ],
        ),
      ],
    );
  }
}
