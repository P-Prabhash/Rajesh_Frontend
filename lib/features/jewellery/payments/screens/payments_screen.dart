import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../layout/jewellery_layout.dart';
import '../providers/payments_provider.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PaymentsProvider(),
      child: JewelleryLayout(
        selectedIndex: 10,
        onItemSelected: (index) {
          if (index == 0) context.go('/jewellery/dashboard');
          if (index == 1) context.go('/jewellery/sales');
          if (index == 2) context.go('/jewellery/purchases');
          if (index == 3) context.go('/jewellery/inventory');
        },
        child: Consumer<PaymentsProvider>(
          builder: (context, provider, child) {
            final paymentList = provider.payments;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Payments & Ledger Receipts', style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  Text('Track customer receipts and supplier payment vouchers.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.borderColor)),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        headingRowColor: WidgetStateProperty.all(AppColors.sidebarBackground),
                        columns: [
                          DataColumn(label: Text('Payment No', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('Date', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('Party Name', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('Transaction Type', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('Amount', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('Mode', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('Status', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                        ],
                        rows: paymentList.map((p) {
                          return DataRow(
                            cells: [
                              DataCell(Text(p.paymentNumber, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.primaryDark))),
                              DataCell(Text(p.date, style: GoogleFonts.poppins())),
                              DataCell(Text(p.partyName, style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                              DataCell(Text(p.transactionType, style: GoogleFonts.poppins())),
                              DataCell(Text('₹ ${p.amount.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                              DataCell(Text(p.paymentMode, style: GoogleFonts.poppins())),
                              DataCell(Text(p.status, style: GoogleFonts.poppins(color: AppColors.success, fontWeight: FontWeight.bold))),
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
        ),
      ),
    );
  }
}
