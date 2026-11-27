import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';

class CustomerHeader extends StatelessWidget {
  final VoidCallback onAddCustomerPressed;
  final VoidCallback onExportPressed;

  const CustomerHeader({
    super.key,
    required this.onAddCustomerPressed,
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
                'Customers',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Manage customer details, gold items, loans and transaction history.',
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
            GoldGradientButton(
              text: '+ Add Customer',
              width: 160,
              height: 44,
              onPressed: onAddCustomerPressed,
            ),
          ],
        ),
      ],
    );
  }
}
