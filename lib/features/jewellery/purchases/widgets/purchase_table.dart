import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/purchase_model.dart';
import 'purchase_status_badge.dart';

class PurchaseTable extends StatelessWidget {
  final List<PurchaseModel> purchases;
  final Function(PurchaseModel purchase) onView;
  final Function(PurchaseModel purchase) onPrint;

  const PurchaseTable({
    super.key,
    required this.purchases,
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
          DataColumn(label: Text('Purchase No', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Date', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Supplier Name', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Mobile', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Metal Type', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Item Details', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Gross Wt', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Net Wt', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Purity', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Total Amount', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Paid Amount', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Balance', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Status', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Actions', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
        ],
        rows: purchases.asMap().entries.map((entry) {
          final idx = entry.key + 1;
          final purchase = entry.value;
          final firstItem = purchase.items.isNotEmpty ? purchase.items.first : null;
          final itemName = firstItem != null ? firstItem.itemName : 'Bullion Stock';
          final purity = firstItem != null ? firstItem.purity : '22K';

          return DataRow(
            cells: [
              DataCell(Text('$idx', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
              DataCell(Text(purchase.purchaseNumber, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
              DataCell(Text(purchase.purchaseDate, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(purchase.supplierName, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
              DataCell(Text(purchase.supplierMobile, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(purchase.metalType, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
              DataCell(Text(itemName, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('${purchase.totalGrossWeight.toStringAsFixed(2)} g', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('${purchase.totalNetWeight.toStringAsFixed(2)} g', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(purity, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('₹ ${purchase.grandTotal.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
              DataCell(Text('₹ ${purchase.paidAmount.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.success))),
              DataCell(Text('₹ ${purchase.balanceAmount.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, color: purchase.balanceAmount > 0 ? AppColors.danger : AppColors.textMuted))),
              DataCell(PurchaseStatusBadge(status: purchase.paymentStatus)),
              DataCell(
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'View Purchase Details',
                      icon: const Icon(Icons.visibility_outlined, size: 18, color: AppColors.textPrimary),
                      onPressed: () => onView(purchase),
                    ),
                    IconButton(
                      tooltip: 'Print Purchase Receipt',
                      icon: const Icon(Icons.print_outlined, size: 18, color: AppColors.primary),
                      onPressed: () => onPrint(purchase),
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
