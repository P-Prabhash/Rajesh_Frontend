import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/inventory_provider.dart';

class StockMovementScreen extends StatelessWidget {
  final VoidCallback onBack;

  const StockMovementScreen({
    super.key,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<InventoryProvider>(
      builder: (context, provider, child) {
        final movements = provider.movements;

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
                    tooltip: 'Back to Inventory List',
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Stock Movement Audit', style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                      Text('Track inventory additions, sales deductions, returns and stock adjustments.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borderColor),
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columnSpacing: 24,
                    headingRowColor: WidgetStateProperty.all(AppColors.sidebarBackground),
                    columns: [
                      DataColumn(label: Text('Movement ID', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                      DataColumn(label: Text('Date', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                      DataColumn(label: Text('Item Code', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                      DataColumn(label: Text('Item Name', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                      DataColumn(label: Text('Movement Type', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                      DataColumn(label: Text('Quantity', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                      DataColumn(label: Text('Weight', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                      DataColumn(label: Text('Reference', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                      DataColumn(label: Text('Created By', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                    ],
                    rows: movements.map((m) {
                      return DataRow(
                        cells: [
                          DataCell(Text(m.id, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryDark))),
                          DataCell(Text(m.date, style: GoogleFonts.poppins(fontSize: 12))),
                          DataCell(Text(m.itemCode, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
                          DataCell(Text(m.itemName, style: GoogleFonts.poppins(fontSize: 12))),
                          DataCell(
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(m.movementType, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                            ),
                          ),
                          DataCell(Text('${m.quantity}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
                          DataCell(Text('${m.weightGrams.toStringAsFixed(2)} g', style: GoogleFonts.poppins(fontSize: 12))),
                          DataCell(Text(m.referenceNumber, style: GoogleFonts.poppins(fontSize: 12))),
                          DataCell(Text(m.createdBy, style: GoogleFonts.poppins(fontSize: 12))),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
