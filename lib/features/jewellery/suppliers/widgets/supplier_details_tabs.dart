import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/supplier_model.dart';

class SupplierDetailsTabs extends StatefulWidget {
  final SupplierModel supplier;

  const SupplierDetailsTabs({
    super.key,
    required this.supplier,
  });

  @override
  State<SupplierDetailsTabs> createState() => _SupplierDetailsTabsState();
}

class _SupplierDetailsTabsState extends State<SupplierDetailsTabs> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.supplier;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondary.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          TabBar(
            controller: _tabController,
            labelColor: AppColors.primaryDark,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorColor: AppColors.primary,
            indicatorWeight: 3,
            labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 13),
            unselectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 13),
            tabs: const [
              Tab(text: 'Overview'),
              Tab(text: 'Purchase History'),
              Tab(text: 'Payment History'),
              Tab(text: 'Transaction History'),
              Tab(text: 'Notes'),
            ],
          ),
          SizedBox(
            height: 440,
            child: TabBarView(
              controller: _tabController,
              children: [
                // TAB 1: OVERVIEW
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Supplier & Contact Info', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _buildTile('Contact Person', s.contactPerson.isEmpty ? 'N/A' : s.contactPerson),
                          _buildTile('Email Address', s.email.isEmpty ? 'N/A' : s.email),
                          _buildTile('GST Number', s.gstNumber.isEmpty ? 'N/A' : s.gstNumber),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Text('Address Details', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                      const SizedBox(height: 10),
                      Text(s.fullAddress, style: GoogleFonts.poppins(fontSize: 13.5, color: AppColors.textPrimary)),
                      const SizedBox(height: 18),
                      Text('Bank Information', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          _buildTile('Bank Name', s.bankName.isEmpty ? 'N/A' : s.bankName),
                          _buildTile('Account Number', s.accountNumber.isEmpty ? 'N/A' : s.accountNumber),
                          _buildTile('IFSC Code', s.ifscCode.isEmpty ? 'N/A' : s.ifscCode),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Text('Financial Overview', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          _buildTile('Total Purchases', '${s.totalPurchasesCount} Orders'),
                          _buildTile('Total Purchase Amount', '₹ ${s.totalPurchasesAmount.toStringAsFixed(2)}', isHighlight: true),
                          _buildTile('Outstanding Balance', '₹ ${s.outstandingBalance.toStringAsFixed(2)}'),
                        ],
                      ),
                    ],
                  ),
                ),

                // TAB 2: PURCHASE HISTORY
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Supplier Purchase Receipts', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      DataTable(
                        headingRowColor: WidgetStateProperty.all(AppColors.sidebarBackground),
                        columns: [
                          DataColumn(label: Text('Purchase No', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('Date', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('Metal Type', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('Grand Total', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('Status', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                        ],
                        rows: [
                          DataRow(cells: [
                            DataCell(Text('RJ-PUR-2026-001', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.primaryDark))),
                            DataCell(Text('23 Nov 2026', style: GoogleFonts.poppins())),
                            DataCell(Text('Gold', style: GoogleFonts.poppins())),
                            DataCell(Text('₹ ${s.totalPurchasesAmount.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                            DataCell(Text('Paid', style: GoogleFonts.poppins(color: AppColors.success, fontWeight: FontWeight.bold))),
                          ]),
                        ],
                      ),
                    ],
                  ),
                ),

                // TAB 3: PAYMENT HISTORY
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Payment Vouchers', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      DataTable(
                        headingRowColor: WidgetStateProperty.all(AppColors.sidebarBackground),
                        columns: [
                          DataColumn(label: Text('Payment ID', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('Date', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('Mode', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('Amount', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                        ],
                        rows: [
                          DataRow(cells: [
                            DataCell(Text('PAY-2001', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.primaryDark))),
                            DataCell(Text('23 Nov 2026', style: GoogleFonts.poppins())),
                            DataCell(Text('Bank Transfer', style: GoogleFonts.poppins())),
                            DataCell(Text('₹ ${s.totalPurchasesAmount.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                          ]),
                        ],
                      ),
                    ],
                  ),
                ),

                // TAB 4: TRANSACTION HISTORY
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Audit Transaction Ledger', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Text('Chronological purchases and payments logged for ${s.supplierName}.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                    ],
                  ),
                ),

                // TAB 5: NOTES
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Supplier Remarks & Credit Terms', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Text(s.notes.isEmpty ? 'No notes recorded for this supplier.' : s.notes, style: GoogleFonts.poppins(fontSize: 13.5, color: AppColors.textPrimary)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTile(String label, String value, {bool isHighlight = false}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: AppColors.sidebarBackground,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.textMuted, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(value, style: GoogleFonts.poppins(fontSize: 13.5, fontWeight: FontWeight.bold, color: isHighlight ? AppColors.primaryDark : AppColors.textPrimary)),
          ],
        ),
      ),
    );
  }
}
