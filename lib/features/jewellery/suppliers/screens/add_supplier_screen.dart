import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/supplier_model.dart';
import '../providers/suppliers_provider.dart';
import '../widgets/supplier_form.dart';

class AddSupplierScreen extends StatelessWidget {
  final SupplierModel? supplierToEdit;
  final VoidCallback onBack;

  const AddSupplierScreen({
    super.key,
    this.supplierToEdit,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SuppliersProvider>(context, listen: false);
    final isEdit = supplierToEdit != null;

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
                tooltip: 'Back to Supplier Directory',
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isEdit ? 'Edit Supplier' : 'Add New Supplier',
                    style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  Text(
                    isEdit ? 'Update supplier information, credit terms and banking parameters.' : 'Register a new bullion, silver or jewellery stock supplier.',
                    style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary),
                  ),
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
            child: SupplierForm(
              initialSupplier: supplierToEdit,
              onSubmit: (supplier, addAnother) async {
                if (isEdit) {
                  await provider.updateSupplier(supplier);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Supplier ${supplier.supplierName} updated successfully!'), backgroundColor: AppColors.success),
                    );
                    onBack();
                  }
                } else {
                  await provider.addSupplier(supplier);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Supplier ${supplier.supplierName} registered successfully!'), backgroundColor: AppColors.success),
                    );
                    if (!addAnother) {
                      onBack();
                    }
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
