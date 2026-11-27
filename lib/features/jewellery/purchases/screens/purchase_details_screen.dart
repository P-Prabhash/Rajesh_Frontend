import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/asset_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/purchase_model.dart';
import '../widgets/purchase_status_badge.dart';

class PurchaseDetailsScreen extends StatelessWidget {
  final PurchaseModel purchase;
  final VoidCallback onBack;

  const PurchaseDetailsScreen({
    super.key,
    required this.purchase,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Action Bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                    onPressed: onBack,
                    tooltip: 'Back to Purchases List',
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Purchase: ${purchase.purchaseNumber}',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              OutlinedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Printing Purchase Receipt ${purchase.purchaseNumber}...')),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.borderColor),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                icon: const Icon(Icons.print, size: 18, color: AppColors.primary),
                label: Text('Print Receipt', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.primaryDark, fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Printable Purchase Receipt Card
          Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 800),
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.borderColor, width: 1.2),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.secondary.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Business Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              gradient: AppColors.goldGradient,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: SvgPicture.asset(
                              AssetConstants.diamondSvg,
                              colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('RAJESH JEWELLERY', style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                              Text('Stock Purchase & Bullion Voucher', style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.primaryDark, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('PURCHASE VOUCHER', style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                          Text('No: ${purchase.purchaseNumber}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                          Text('Date: ${purchase.purchaseDate}', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary)),
                        ],
                      ),
                    ],
                  ),
                  const Divider(height: 32, color: AppColors.borderColor),

                  // Supplier Info
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Supplier Details:', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textMuted)),
                          Text(purchase.supplierName, style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                          if (purchase.supplierMobile.isNotEmpty)
                            Text('Mobile: ${purchase.supplierMobile}', style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary)),
                          if (purchase.supplierGst.isNotEmpty)
                            Text('GST: ${purchase.supplierGst}', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary)),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Payment Method:', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textMuted)),
                          Text(purchase.paymentMode, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                          const SizedBox(height: 4),
                          PurchaseStatusBadge(status: purchase.paymentStatus),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Purchased Items Table
                  Text('Purchased Items Breakdown', style: GoogleFonts.playfairDisplay(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(height: 10),
                  Table(
                    border: TableBorder.all(color: AppColors.borderColor, width: 1),
                    columnWidths: const {
                      0: FlexColumnWidth(3),
                      1: FlexColumnWidth(1),
                      2: FlexColumnWidth(1.5),
                      3: FlexColumnWidth(1.5),
                      4: FlexColumnWidth(2),
                    },
                    children: [
                      TableRow(
                        decoration: const BoxDecoration(color: AppColors.sidebarBackground),
                        children: [
                          _buildTableCell('Item Description', isHeader: true),
                          _buildTableCell('Purity', isHeader: true),
                          _buildTableCell('Net Wt', isHeader: true),
                          _buildTableCell('Rate/g', isHeader: true),
                          _buildTableCell('Amount', isHeader: true),
                        ],
                      ),
                      ...purchase.items.map((item) => TableRow(
                            children: [
                              _buildTableCell(item.itemName),
                              _buildTableCell(item.purity),
                              _buildTableCell('${item.netWeight} g'),
                              _buildTableCell('₹ ${item.ratePerGram}'),
                              _buildTableCell('₹ ${item.itemTotal.toStringAsFixed(2)}', isBold: true),
                            ],
                          )),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Summary Totals
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      width: 320,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.sidebarBackground,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      child: Column(
                        children: [
                          _buildSummaryRow('Stock Subtotal:', '₹ ${purchase.subtotal.toStringAsFixed(2)}'),
                          _buildSummaryRow('Making Charges:', '₹ ${purchase.makingChargesTotal.toStringAsFixed(2)}'),
                          const Divider(height: 16, color: AppColors.borderColor),
                          _buildSummaryRow('Grand Total:', '₹ ${purchase.grandTotal.toStringAsFixed(2)}', isBold: true, fontSize: 16),
                          _buildSummaryRow('Paid Amount:', '₹ ${purchase.paidAmount.toStringAsFixed(2)}', isSuccess: true),
                          _buildSummaryRow('Balance Payable:', '₹ ${purchase.balanceAmount.toStringAsFixed(2)}', isDanger: purchase.balanceAmount > 0),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Signatures Footer
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Supplier Signature', style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                          const SizedBox(height: 24),
                          Container(width: 120, height: 1, color: AppColors.textPrimary),
                        ],
                      ),
                      Column(
                        children: [
                          const SizedBox(height: 24),
                          Container(width: 120, height: 1, color: AppColors.textPrimary),
                          const SizedBox(height: 4),
                          Text('Authorized Signatory', style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableCell(String text, {bool isHeader = false, bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: isHeader || isBold ? FontWeight.bold : FontWeight.normal,
          color: isHeader ? AppColors.primaryDark : AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isBold = false, double fontSize = 13, bool isSuccess = false, bool isDanger = false}) {
    Color valColor = AppColors.textPrimary;
    if (isSuccess) valColor = AppColors.success;
    if (isDanger) valColor = AppColors.danger;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: fontSize, fontWeight: isBold ? FontWeight.bold : FontWeight.w500, color: AppColors.textSecondary)),
          Text(value, style: GoogleFonts.poppins(fontSize: fontSize, fontWeight: isBold ? FontWeight.bold : FontWeight.w600, color: valColor)),
        ],
      ),
    );
  }
}
