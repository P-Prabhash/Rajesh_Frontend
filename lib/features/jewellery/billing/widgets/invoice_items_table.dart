import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/invoice_model.dart';

class InvoiceItemsTable extends StatelessWidget {
  final List<InvoiceItemModel> items;

  const InvoiceItemsTable({
    super.key,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: 18,
        headingRowColor: WidgetStateProperty.all(AppColors.sidebarBackground),
        columns: [
          DataColumn(label: Text('S.No', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
          DataColumn(label: Text('Item Name', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
          DataColumn(label: Text('Item Code', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
          DataColumn(label: Text('Metal', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
          DataColumn(label: Text('Purity', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
          DataColumn(label: Text('Gross Wt', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
          DataColumn(label: Text('Stone Wt', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
          DataColumn(label: Text('Net Wt', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
          DataColumn(label: Text('Qty', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
          DataColumn(label: Text('Rate (₹/g)', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
          DataColumn(label: Text('Making Charges', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
          DataColumn(label: Text('Total Amount', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
        ],
        rows: items.asMap().entries.map((entry) {
          final idx = entry.key + 1;
          final item = entry.value;

          return DataRow(
            cells: [
              DataCell(Text('$idx', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
              DataCell(Text(item.itemName, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
              DataCell(Text(item.itemCode, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.primaryDark, fontWeight: FontWeight.bold))),
              DataCell(Text(item.metalType, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(item.purity, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('${item.grossWeight.toStringAsFixed(2)} g', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('${item.stoneWeight.toStringAsFixed(2)} g', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('${item.netWeight.toStringAsFixed(2)} g', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
              DataCell(Text('${item.quantity}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
              DataCell(Text('₹ ${item.ratePerGram.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('₹ ${item.makingCharges.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('₹ ${item.totalAmount.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryDark))),
            ],
          );
        }).toList(),
      ),
    );
  }
}
