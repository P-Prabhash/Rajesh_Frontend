import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/report_model.dart';

class ReportDataTable extends StatelessWidget {
  final List<ReportItemModel> items;
  final String sortColumn;
  final bool sortAscending;
  final Function(String column) onSort;

  const ReportDataTable({
    super.key,
    required this.items,
    required this.sortColumn,
    required this.sortAscending,
    required this.onSort,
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
          DataColumn(
            label: InkWell(
              onTap: () => onSort('date'),
              child: Row(
                children: [
                  Text('Date', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark)),
                  if (sortColumn == 'date') Icon(sortAscending ? Icons.arrow_upward : Icons.arrow_downward, size: 14, color: AppColors.primary),
                ],
              ),
            ),
          ),
          DataColumn(
            label: InkWell(
              onTap: () => onSort('code'),
              child: Row(
                children: [
                  Text('Voucher / Code', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark)),
                  if (sortColumn == 'code') Icon(sortAscending ? Icons.arrow_upward : Icons.arrow_downward, size: 14, color: AppColors.primary),
                ],
              ),
            ),
          ),
          DataColumn(label: Text('Item / Statement Description', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(label: Text('Party / Customer', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(label: Text('Type', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(label: Text('Metal', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
          DataColumn(
            label: InkWell(
              onTap: () => onSort('weight'),
              child: Row(
                children: [
                  Text('Weight', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark)),
                  if (sortColumn == 'weight') Icon(sortAscending ? Icons.arrow_upward : Icons.arrow_downward, size: 14, color: AppColors.primary),
                ],
              ),
            ),
          ),
          DataColumn(
            label: InkWell(
              onTap: () => onSort('amount'),
              child: Row(
                children: [
                  Text('Total Amount', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark)),
                  if (sortColumn == 'amount') Icon(sortAscending ? Icons.arrow_upward : Icons.arrow_downward, size: 14, color: AppColors.primary),
                ],
              ),
            ),
          ),
          DataColumn(label: Text('Status', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark))),
        ],
        rows: items.asMap().entries.map((entry) {
          final idx = entry.key + 1;
          final i = entry.value;

          return DataRow(
            cells: [
              DataCell(Text('$idx', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
              DataCell(Text(i.date, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(i.code, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryDark))),
              DataCell(Text(i.title, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
              DataCell(Text(i.partyName, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(i.type, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(i.metalType, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('${i.weightGrams.toStringAsFixed(2)} g', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('₹ ${i.totalAmount.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryDark))),
              DataCell(
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(i.paymentStatus, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.success)),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
