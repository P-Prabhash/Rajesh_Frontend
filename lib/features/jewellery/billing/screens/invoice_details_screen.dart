import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/invoice_model.dart';
import '../widgets/invoice_details_header.dart';
import '../widgets/invoice_items_table.dart';
import '../widgets/invoice_payment_details.dart';
import '../widgets/invoice_totals_section.dart';

class InvoiceDetailsScreen extends StatelessWidget {
  final InvoiceModel invoice;
  final VoidCallback onBack;
  final VoidCallback onPrint;
  final VoidCallback onDownloadPdf;

  const InvoiceDetailsScreen({
    super.key,
    required this.invoice,
    required this.onBack,
    required this.onPrint,
    required this.onDownloadPdf,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Bar
          InvoiceDetailsHeader(
            invoice: invoice,
            onBack: onBack,
            onPrint: onPrint,
            onDownloadPdf: onDownloadPdf,
          ),
          const SizedBox(height: 20),

          // Main Invoice Document Container
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.borderColor, width: 1.2),
              boxShadow: [
                BoxShadow(
                  color: AppColors.secondary.withValues(alpha: 0.08),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Store Info Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('RAJESH JEWELLERY', style: GoogleFonts.playfairDisplay(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                        Text('Commercial Street, Bengaluru, Karnataka 560001', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary)),
                        Text('GSTIN: 29AABCS1234F1Z1 | Mobile: +91 98765 43210', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary)),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('INVOICE VOUCHER', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                        Text('Invoice #: ${invoice.invoiceNumber}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                        Text('Date: ${invoice.invoiceDate}', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary)),
                      ],
                    ),
                  ],
                ),
                const Divider(height: 28, color: AppColors.borderColor),

                // Customer Info
                Text('Customer Profile', style: GoogleFonts.playfairDisplay(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                const SizedBox(height: 8),
                Text('Name: ${invoice.customerName} | ID: ${invoice.customerId} | Mobile: ${invoice.customerMobile}', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
                Text('Billing Address: ${invoice.customerAddress}', style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary)),
                const SizedBox(height: 20),

                // Item Breakdown Table
                Text('Purchased Items', style: GoogleFonts.playfairDisplay(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                const SizedBox(height: 10),
                InvoiceItemsTable(items: invoice.items),
                const SizedBox(height: 24),

                // Totals & Payment Details Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: InvoicePaymentDetails(invoice: invoice)),
                    const SizedBox(width: 20),
                    InvoiceTotalsSection(invoice: invoice),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
