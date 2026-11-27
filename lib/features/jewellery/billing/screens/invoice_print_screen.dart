import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/invoice_model.dart';
import '../widgets/invoice_print_preview.dart';

class InvoicePrintScreen extends StatelessWidget {
  final InvoiceModel invoice;
  final VoidCallback onBack;

  const InvoicePrintScreen({
    super.key,
    required this.invoice,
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                    onPressed: onBack,
                    tooltip: 'Back to Invoice Details',
                  ),
                  const SizedBox(width: 8),
                  Text('Print Preview – Invoice ${invoice.invoiceNumber}', style: GoogleFonts.playfairDisplay(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Sending Invoice ${invoice.invoiceNumber} to printer...')),
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                icon: const Icon(Icons.print, size: 16, color: Colors.white),
                label: Text('Print Now', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          InvoicePrintPreview(invoice: invoice),
        ],
      ),
    );
  }
}
