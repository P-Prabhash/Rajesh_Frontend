import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../suppliers/models/supplier_model.dart';

class SupplierDetailsForm extends StatelessWidget {
  final TextEditingController supplierNameController;
  final TextEditingController supplierMobileController;
  final TextEditingController supplierAddressController;
  final TextEditingController supplierGstController;
  final List<SupplierModel> availableSuppliers;
  final ValueChanged<SupplierModel> onSupplierSelected;

  const SupplierDetailsForm({
    super.key,
    required this.supplierNameController,
    required this.supplierMobileController,
    required this.supplierAddressController,
    required this.supplierGstController,
    required this.availableSuppliers,
    required this.onSupplierSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search / Dropdown Existing Suppliers
        if (availableSuppliers.isNotEmpty) ...[
          Text('Select Existing Supplier', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 4),
          Container(
            height: 42,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.sidebarBackground,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<SupplierModel>(
                hint: Text('Choose a supplier from database...', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textMuted)),
                isExpanded: true,
                icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
                items: availableSuppliers
                    .map((supplier) => DropdownMenuItem(
                          value: supplier,
                          child: Text('${supplier.supplierName} (${supplier.mobileNumber})', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textPrimary)),
                        ))
                    .toList(),
                onChanged: (selected) {
                  if (selected != null) {
                    onSupplierSelected(selected);
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 14),
        ],

        Row(
          children: [
            Expanded(
              child: _buildTextField(
                controller: supplierNameController,
                label: 'Supplier Name *',
                hint: 'Enter supplier / trader name',
                validator: (val) => val == null || val.trim().isEmpty ? 'Supplier name is required' : null,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildTextField(
                controller: supplierMobileController,
                label: 'Mobile Number *',
                hint: 'Enter supplier mobile number',
                keyboardType: TextInputType.phone,
                validator: (val) => val == null || val.trim().isEmpty ? 'Mobile number is required' : null,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                controller: supplierAddressController,
                label: 'Supplier Address',
                hint: 'City / Market address',
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildTextField(
                controller: supplierGstController,
                label: 'GST Number (Optional)',
                hint: 'e.g. 29AABCS1234F1Z1',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.poppins(fontSize: 12, color: AppColors.textMuted),
            filled: true,
            fillColor: AppColors.sidebarBackground,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.primary, width: 1.8),
            ),
          ),
        ),
      ],
    );
  }
}
