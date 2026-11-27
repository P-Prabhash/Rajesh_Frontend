import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';

class LedgerEntryModel {
  final String date;
  final String refNo;
  final String particulars;
  final String accountType; // Customer, Supplier, Sales, Purchase, Pawn Loan, Cash
  final double debit;
  final double credit;
  final double runningBalance;

  LedgerEntryModel({
    required this.date,
    required this.refNo,
    required this.particulars,
    required this.accountType,
    required this.debit,
    required this.credit,
    required this.runningBalance,
  });
}

class CentralLedgerScreen extends StatefulWidget {
  const CentralLedgerScreen({super.key});

  @override
  State<CentralLedgerScreen> createState() => _CentralLedgerScreenState();
}

class _CentralLedgerScreenState extends State<CentralLedgerScreen> {
  String _selectedLedgerType = 'All';

  final List<LedgerEntryModel> _entries = [
    LedgerEntryModel(date: '2026-11-25 12:40', refNo: 'RJ-INV-1009', particulars: 'Sales Invoice Receipt - Customer Prabhas', accountType: 'Sales Ledger', debit: 0.0, credit: 275000.0, runningBalance: 275000.0),
    LedgerEntryModel(date: '2026-11-25 12:35', refNo: 'RJ-INV-1008', particulars: 'Sales Invoice Receipt - Customer Rajesh Kumar', accountType: 'Sales Ledger', debit: 0.0, credit: 58000.0, runningBalance: 333000.0),
    LedgerEntryModel(date: '2026-11-24 15:45', refNo: 'PUR-VOGUE-1', particulars: 'Bullion Metal Purchase - Supplier Vogue Gems', accountType: 'Purchase Ledger', debit: 303200.0, credit: 0.0, runningBalance: 29800.0),
    LedgerEntryModel(date: '2026-11-24 12:03', refNo: 'PAY-SL-1001', particulars: 'Supplier Payout Settlement - Classic Gold Wholesalers', accountType: 'Supplier Ledger', debit: 689392.0, credit: 0.0, runningBalance: -659592.0),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _entries.where((e) =>
      _selectedLedgerType == 'All' || e.accountType.toLowerCase().contains(_selectedLedgerType.toLowerCase())
    ).toList();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Central Accounting Ledger', style: GoogleFonts.playfairDisplay(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  Text('Consolidated double-entry transaction ledgers for Sales, Purchases, Customers, Suppliers & Pawn Loans.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                ],
              ),
              OutlinedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Exporting Central Ledger to Excel/PDF...')),
                  );
                },
                icon: const Icon(Icons.table_chart_outlined, color: AppColors.primaryMaroon, size: 18),
                label: Text('Export Ledger', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.primaryMaroon)),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Ledger Category Tabs
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'Sales Ledger', 'Purchase Ledger', 'Customer Ledger', 'Supplier Ledger', 'Cash Ledger'].map((type) {
                final isSelected = _selectedLedgerType == type;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(type),
                    selected: isSelected,
                    selectedColor: AppColors.primaryMaroon,
                    labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.textPrimary, fontWeight: FontWeight.bold),
                    onSelected: (_) => setState(() => _selectedLedgerType = type),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 20),

          // Table
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: DataTable(
              columns: [
                DataColumn(label: Text('Date & Time', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                DataColumn(label: Text('Reference No', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                DataColumn(label: Text('Particulars / Description', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                DataColumn(label: Text('Ledger Account', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                DataColumn(label: Text('Debit (₹)', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                DataColumn(label: Text('Credit (₹)', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                DataColumn(label: Text('Running Balance (₹)', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
              ],
              rows: filtered.map((e) {
                return DataRow(
                  cells: [
                    DataCell(Text(e.date, style: GoogleFonts.poppins(fontSize: 12))),
                    DataCell(Text(e.refNo, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.primaryMaroon))),
                    DataCell(Text(e.particulars, style: GoogleFonts.poppins(fontSize: 12))),
                    DataCell(Text(e.accountType, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
                    DataCell(Text(e.debit > 0 ? '₹ ${e.debit.toStringAsFixed(2)}' : '-', style: GoogleFonts.poppins(color: AppColors.danger, fontWeight: FontWeight.bold))),
                    DataCell(Text(e.credit > 0 ? '₹ ${e.credit.toStringAsFixed(2)}' : '-', style: GoogleFonts.poppins(color: AppColors.success, fontWeight: FontWeight.bold))),
                    DataCell(Text('₹ ${e.runningBalance.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
