import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/sale_model.dart';
import 'sales_status_badge.dart';

class SalesTable extends StatelessWidget {
  final List<SaleModel> sales;
  final Function(SaleModel sale) onView;
  final Function(SaleModel sale) onPrint;

  const SalesTable({
    super.key,
    required this.sales,
    required this.onView,
    required this.onPrint,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: DataTable(
        columnSpacing: 22,
        headingRowColor: WidgetStateProperty.all(const Color(0xFFF4F6F9)),
        headingRowHeight: 46,
        dataRowMinHeight: 52,
        dataRowMaxHeight: 56,
        columns: [
          DataColumn(label: Text('S.No', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Invoice Number', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Date', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Customer Name', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Mobile', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Item Details', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Gross Wt', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Net Wt', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Total Amount', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Paid Amount', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Balance', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Status', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Actions', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
        ],
        rows: sales.asMap().entries.map((entry) {
          final idx = entry.key + 1;
          final sale = entry.value;
          final firstItemName = sale.items.isNotEmpty ? sale.items.first.name : 'Jewellery Item';

          return DataRow(
            cells: [
              DataCell(Text('$idx', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
              DataCell(Text(sale.invoiceNumber, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
              DataCell(Text(sale.date, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(sale.customerName, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
              DataCell(Text(sale.customerMobile, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(firstItemName, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('${sale.grossWeight.toStringAsFixed(2)} g', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('${sale.netWeight.toStringAsFixed(2)} g', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('₹ ${sale.grandTotal.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
              DataCell(Text('₹ ${sale.paidAmount.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.success))),
              DataCell(Text('₹ ${sale.balanceAmount.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, color: sale.balanceAmount > 0 ? AppColors.danger : AppColors.textMuted))),
              DataCell(SalesStatusBadge(status: sale.paymentStatus)),
              DataCell(
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'View Sale Details',
                      icon: const Icon(Icons.visibility_outlined, size: 18, color: AppColors.textPrimary),
                      onPressed: () => onView(sale),
                    ),
                    IconButton(
                      tooltip: 'Print Invoice',
                      icon: const Icon(Icons.print_outlined, size: 18, color: AppColors.primary),
                      onPressed: () => onPrint(sale),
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
