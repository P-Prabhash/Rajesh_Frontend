import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/supplier_model.dart';

class SupplierDetailsHeader extends StatelessWidget {
  final SupplierModel supplier;
  final VoidCallback onBack;
  final VoidCallback onEdit;
  final VoidCallback onViewPurchases;

  const SupplierDetailsHeader({
    super.key,
    required this.supplier,
    required this.onBack,
    required this.onEdit,
    required this.onViewPurchases,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = supplier.status == 'Active';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.primary),
              onPressed: onBack,
              tooltip: 'Back to Supplier Directory',
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(supplier.supplierName, style: GoogleFonts.playfairDisplay(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: (isActive ? AppColors.success : AppColors.textSecondary).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(supplier.status, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: isActive ? AppColors.success : AppColors.textSecondary)),
                    ),
                  ],
                ),
                Text('Supplier ID: ${supplier.supplierId} | Type: ${supplier.supplierType} | Mobile: ${supplier.mobileNumber}', style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary)),
              ],
            ),
          ],
        ),

        Row(
          children: [
            OutlinedButton.icon(
              onPressed: onViewPurchases,
              style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.borderColor)),
              icon: const Icon(Icons.shopping_bag_outlined, size: 16, color: AppColors.primary),
              label: Text('New Purchase Order', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.primaryDark, fontSize: 13)),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: onEdit,
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
              icon: const Icon(Icons.edit, size: 16, color: Colors.white),
              label: Text('Edit Supplier', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13)),
            ),
          ],
        ),
      ],
    );
  }
}
