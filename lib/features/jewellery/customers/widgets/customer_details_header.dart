import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/customer_model.dart';

class CustomerDetailsHeader extends StatelessWidget {
  final CustomerModel customer;
  final VoidCallback onBack;
  final VoidCallback onEdit;

  const CustomerDetailsHeader({
    super.key,
    required this.customer,
    required this.onBack,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = customer.status == 'Active';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.primary),
              onPressed: onBack,
              tooltip: 'Back to Customer Directory',
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(customer.customerName, style: GoogleFonts.playfairDisplay(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: (isActive ? AppColors.success : AppColors.textSecondary).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(customer.status, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: isActive ? AppColors.success : AppColors.textSecondary)),
                    ),
                  ],
                ),
                Text('Customer ID: ${customer.customerId} | Mobile: ${customer.mobileNumber}', style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary)),
              ],
            ),
          ],
        ),

        ElevatedButton.icon(
          onPressed: onEdit,
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
          icon: const Icon(Icons.edit, size: 16, color: Colors.white),
          label: Text('Edit Customer', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13)),
        ),
      ],
    );
  }
}
