import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/invoice_model.dart';

class InvoiceDetailsHeader extends StatelessWidget {
  final InvoiceModel invoice;
  final VoidCallback onBack;
  final VoidCallback onPrint;
  final VoidCallback onDownloadPdf;

  const InvoiceDetailsHeader({
    super.key,
    required this.invoice,
    required this.onBack,
    required this.onPrint,
    required this.onDownloadPdf,
  });

  @override
  Widget build(BuildContext context) {
    final isConfirmed = invoice.invoiceStatus == 'Confirmed';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.primary),
              onPressed: onBack,
              tooltip: 'Back to Invoices',
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('Invoice: ${invoice.invoiceNumber}', style: GoogleFonts.playfairDisplay(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: (isConfirmed ? AppColors.success : AppColors.textSecondary).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(invoice.invoiceStatus, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: isConfirmed ? AppColors.success : AppColors.textSecondary)),
                    ),
                  ],
                ),
                Text('Date: ${invoice.invoiceDate} | Customer: ${invoice.customerName} (${invoice.customerMobile})', style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary)),
              ],
            ),
          ],
        ),

        Row(
          children: [
            OutlinedButton.icon(
              onPressed: onDownloadPdf,
              style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.borderColor)),
              icon: const Icon(Icons.picture_as_pdf_outlined, size: 16, color: AppColors.primary),
              label: Text('Download PDF', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.primaryDark, fontSize: 13)),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: onPrint,
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
              icon: const Icon(Icons.print, size: 16, color: Colors.white),
              label: Text('Print Invoice', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13)),
            ),
          ],
        ),
      ],
    );
  }
}
