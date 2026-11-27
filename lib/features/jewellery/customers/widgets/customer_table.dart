import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/customer_model.dart';

class CustomerTable extends StatelessWidget {
  final List<CustomerModel> customers;
  final Function(CustomerModel customer) onView;
  final Function(CustomerModel customer) onEdit;
  final Function(CustomerModel customer) onDeactivate;

  const CustomerTable({
    super.key,
    required this.customers,
    required this.onView,
    required this.onEdit,
    required this.onDeactivate,
  });

  String _maskAadhaar(String? raw) {
    if (raw == null || raw.isEmpty) return '-';
    final clean = raw.replaceAll(' ', '').replaceAll('-', '');
    if (clean.length == 12) {
      return 'XXXX-XXXX-${clean.substring(8)}';
    }
    return clean;
  }

  String _maskPan(String? raw) {
    if (raw == null || raw.isEmpty) return '-';
    final clean = raw.trim().toUpperCase();
    if (clean.length == 10) {
      return '${clean.substring(0, 2)}XXXX${clean.substring(6)}';
    }
    return clean;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: DataTable(
        columnSpacing: 20,
        headingRowColor: WidgetStateProperty.all(const Color(0xFFF4F6F9)),
        headingRowHeight: 46,
        dataRowMinHeight: 52,
        dataRowMaxHeight: 56,
        columns: [
          DataColumn(label: Text('S.No', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Customer ID', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Customer Name', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Mobile No.', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Aadhaar No.', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('PAN No.', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Gold Items', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Active Loans', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Outstanding (₹)', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Status', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Actions', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
        ],
        rows: customers.asMap().entries.map((entry) {
          final idx = entry.key + 1;
          final c = entry.value;
          final isActive = c.status == 'Active';

          return DataRow(
            cells: [
              DataCell(Text('$idx', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
              DataCell(Text(c.customerId, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
              DataCell(Text(c.customerName, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
              DataCell(Text(c.mobileNumber, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(_maskAadhaar(c.aadhaarNumber), style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(_maskPan(c.panNumber), style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('${c.totalPurchasesAmount > 0 ? 2 : 1} Items', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
              DataCell(Text('${c.outstandingBalance > 0 ? 1 : 0} Loans', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
              DataCell(Text('₹ ${c.outstandingBalance.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: c.outstandingBalance > 0 ? AppColors.danger : AppColors.textPrimary))),
              DataCell(
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: (isActive ? AppColors.success : AppColors.danger).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: (isActive ? AppColors.success : AppColors.danger).withValues(alpha: 0.4)),
                  ),
                  child: Text(
                    c.status,
                    style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: isActive ? AppColors.success : AppColors.danger),
                  ),
                ),
              ),
              DataCell(
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'View Customer Profile',
                      icon: const Icon(Icons.visibility_outlined, size: 18, color: AppColors.textPrimary),
                      onPressed: () => onView(c),
                    ),
                    IconButton(
                      tooltip: 'Edit Customer',
                      icon: const Icon(Icons.edit_outlined, size: 18, color: AppColors.primary),
                      onPressed: () => onEdit(c),
                    ),
                    IconButton(
                      tooltip: 'Deactivate / Block',
                      icon: const Icon(Icons.block_outlined, size: 18, color: AppColors.danger),
                      onPressed: () => onDeactivate(c),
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
