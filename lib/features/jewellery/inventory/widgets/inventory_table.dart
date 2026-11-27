import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/inventory_item_model.dart';
import 'inventory_status_badge.dart';

class InventoryTable extends StatelessWidget {
  final List<InventoryItemModel> items;
  final Function(InventoryItemModel item) onView;
  final Function(InventoryItemModel item) onEdit;
  final Function(InventoryItemModel item) onAdjust;

  const InventoryTable({
    super.key,
    required this.items,
    required this.onView,
    required this.onEdit,
    required this.onAdjust,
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
          DataColumn(label: Text('Item Code', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Item Name', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Metal', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Category', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Purity', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Gross Wt', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Net Wt', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Available Qty', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Valuation', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Stock Status', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Actions', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
        ],
        rows: items.asMap().entries.map((entry) {
          final idx = entry.key + 1;
          final item = entry.value;

          return DataRow(
            cells: [
              DataCell(Text('$idx', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
              DataCell(Text(item.itemCode, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
              DataCell(Text(item.itemName, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
              DataCell(Text(item.metalType, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(item.category, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(item.purity, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
              DataCell(Text('${item.grossWeight.toStringAsFixed(2)} g', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('${item.netWeight.toStringAsFixed(2)} g', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('${item.availableQuantity}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
              DataCell(Text('₹ ${item.valuation.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
              DataCell(InventoryStatusBadge(status: item.stockStatus)),
              DataCell(
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'View Item Details',
                      icon: const Icon(Icons.visibility_outlined, size: 18, color: AppColors.textPrimary),
                      onPressed: () => onView(item),
                    ),
                    IconButton(
                      tooltip: 'Edit Item',
                      icon: const Icon(Icons.edit_outlined, size: 18, color: AppColors.primary),
                      onPressed: () => onEdit(item),
                    ),
                    IconButton(
                      tooltip: 'Stock Adjustment',
                      icon: const Icon(Icons.tune, size: 18, color: AppColors.textSecondary),
                      onPressed: () => onAdjust(item),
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
