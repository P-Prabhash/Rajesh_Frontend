import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/invoice_model.dart';

class InvoicePrintPreview extends StatelessWidget {
  final InvoiceModel invoice;

  const InvoicePrintPreview({
    super.key,
    required this.invoice,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 800,
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Store Branding Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('RAJESH JEWELLERY', style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                    Text('Fine Gold, Silver & Diamond Jewellery', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary)),
                    Text('Commercial Street, Bengaluru, Karnataka 560001', style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.textSecondary)),
                    Text('GSTIN: 29AABCS1234F1Z1 | Tel: +91 98765 43210', style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.textSecondary)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('TAX INVOICE', style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                    Text('Invoice #: ${invoice.invoiceNumber}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold)),
                    Text('Date: ${invoice.invoiceDate}', style: GoogleFonts.poppins(fontSize: 12)),
                  ],
                ),
              ],
            ),
            const Divider(height: 28, thickness: 1.5, color: AppColors.borderColor),

            // Billed To Customer Info
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('BILLED TO:', style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textMuted)),
                    Text(invoice.customerName, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                    Text('Mobile: ${invoice.customerMobile}', style: GoogleFonts.poppins(fontSize: 12)),
                    Text('Address: ${invoice.customerAddress}', style: GoogleFonts.poppins(fontSize: 12)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('PAYMENT DETAILS:', style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textMuted)),
                    Text('Mode: ${invoice.paymentMode}', style: GoogleFonts.poppins(fontSize: 12)),
                    Text('Ref: ${invoice.paymentReference.isEmpty ? "N/A" : invoice.paymentReference}', style: GoogleFonts.poppins(fontSize: 12)),
                    Text('Status: ${invoice.paymentStatus}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.success)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Items Table
            Table(
              border: TableBorder.all(color: AppColors.borderColor, width: 1),
              children: [
                TableRow(
                  decoration: const BoxDecoration(color: AppColors.sidebarBackground),
                  children: [
                    _cell('S.No', isHeader: true),
                    _cell('Item Description', isHeader: true),
                    _cell('Purity', isHeader: true),
                    _cell('Net Wt', isHeader: true),
                    _cell('Qty', isHeader: true),
                    _cell('Rate (₹/g)', isHeader: true),
                    _cell('Making (₹)', isHeader: true),
                    _cell('Total (₹)', isHeader: true),
                  ],
                ),
                ...invoice.items.asMap().entries.map((entry) {
                  final idx = entry.key + 1;
                  final item = entry.value;
                  return TableRow(
                    children: [
                      _cell('$idx'),
                      _cell(item.itemName),
                      _cell(item.purity),
                      _cell('${item.netWeight.toStringAsFixed(2)} g'),
                      _cell('${item.quantity}'),
                      _cell('₹ ${item.ratePerGram.toStringAsFixed(2)}'),
                      _cell('₹ ${item.makingCharges.toStringAsFixed(2)}'),
                      _cell('₹ ${item.totalAmount.toStringAsFixed(2)}'),
                    ],
                  );
                }),
              ],
            ),
            const SizedBox(height: 20),

            // Totals Summary Block
            Align(
              alignment: Alignment.centerRight,
              child: SizedBox(
                width: 280,
                child: Column(
                  children: [
                    _printRow('Subtotal', '₹ ${invoice.subtotal.toStringAsFixed(2)}'),
                    _printRow('Making Charges', '₹ ${invoice.makingChargesTotal.toStringAsFixed(2)}'),
                    _printRow('CGST (1.5%)', '₹ ${invoice.cgst.toStringAsFixed(2)}'),
                    _printRow('SGST (1.5%)', '₹ ${invoice.sgst.toStringAsFixed(2)}'),
                    const Divider(height: 12, color: AppColors.borderColor),
                    _printRow('Grand Total', '₹ ${invoice.grandTotal.toStringAsFixed(2)}', isBold: true),
                    _printRow('Amount Paid', '₹ ${invoice.paidAmount.toStringAsFixed(2)}'),
                    _printRow('Balance Due', '₹ ${invoice.balanceAmount.toStringAsFixed(2)}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Signatures & Terms
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Terms & Conditions:', style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold)),
                    Text('1. Pure Hallmark Certified Jewellery.\n2. Goods once sold are non-refundable without bill.', style: GoogleFonts.poppins(fontSize: 10, color: AppColors.textSecondary)),
                  ],
                ),
                Column(
                  children: [
                    const SizedBox(height: 30),
                    Container(width: 140, height: 1, color: AppColors.borderColor),
                    const SizedBox(height: 4),
                    Text('Authorized Signatory', style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _cell(String text, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: isHeader ? 11.5 : 11,
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _printRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}
