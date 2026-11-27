import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/supplier_model.dart';

class SupplierTable extends StatelessWidget {
  final List<SupplierModel> suppliers;
  final Function(SupplierModel supplier) onView;
  final Function(SupplierModel supplier) onEdit;
  final Function(SupplierModel supplier) onDeactivate;

  const SupplierTable({
    super.key,
    required this.suppliers,
    required this.onView,
    required this.onEdit,
    required this.onDeactivate,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: DataTable(
        columnSpacing: 22,
        headingRowColor: WidgetStateProperty.all(AppColors.sidebarBackground),
        headingRowHeight: 46,
        dataRowMinHeight: 52,
        dataRowMaxHeight: 56,
        columns: [
          DataColumn(label: Text('S.No', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(label: Text('Supplier ID', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(label: Text('Supplier Name', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(label: Text('Contact Person', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(label: Text('Mobile Number', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(label: Text('Email', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(label: Text('City', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(label: Text('Total Purchases', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(label: Text('Total Amount', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(label: Text('Outstanding', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(label: Text('Status', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(label: Text('Actions', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
        ],
        rows: suppliers.asMap().entries.map((entry) {
          final idx = entry.key + 1;
          final s = entry.value;
          final isActive = s.status == 'Active';

          return DataRow(
            cells: [
              DataCell(Text('$idx', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
              DataCell(Text(s.supplierId, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryDark))),
              DataCell(Text(s.supplierName, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
              DataCell(Text(s.contactPerson.isEmpty ? 'N/A' : s.contactPerson, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(s.mobileNumber, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(s.email.isEmpty ? 'N/A' : s.email, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(s.city, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('${s.totalPurchasesCount} Orders', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
              DataCell(Text('₹ ${s.totalPurchasesAmount.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryDark))),
              DataCell(Text('₹ ${s.outstandingBalance.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, color: s.outstandingBalance > 0 ? AppColors.danger : AppColors.textPrimary))),
              DataCell(
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: (isActive ? AppColors.success : AppColors.textSecondary).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: (isActive ? AppColors.success : AppColors.textSecondary).withValues(alpha: 0.4)),
                  ),
                  child: Text(
                    s.status,
                    style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: isActive ? AppColors.success : AppColors.textSecondary),
                  ),
                ),
              ),
              DataCell(
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'View Profile',
                      icon: const Icon(Icons.visibility_outlined, size: 18, color: AppColors.primary),
                      onPressed: () => onView(s),
                    ),
                    IconButton(
                      tooltip: 'Edit Supplier',
                      icon: const Icon(Icons.edit_outlined, size: 18, color: AppColors.secondary),
                      onPressed: () => onEdit(s),
                    ),
                    IconButton(
                      tooltip: 'Deactivate',
                      icon: const Icon(Icons.block_outlined, size: 18, color: AppColors.danger),
                      onPressed: () => onDeactivate(s),
                    ),
                  ],
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
