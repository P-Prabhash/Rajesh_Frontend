import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/invoice_model.dart';

class InvoiceTable extends StatelessWidget {
  final List<InvoiceModel> invoices;
  final Function(InvoiceModel invoice) onView;
  final Function(InvoiceModel invoice) onPrint;
  final Function(InvoiceModel invoice) onDownloadPdf;
  final Function(InvoiceModel invoice) onCancel;

  const InvoiceTable({
    super.key,
    required this.invoices,
    required this.onView,
    required this.onPrint,
    required this.onDownloadPdf,
    required this.onCancel,
  });

  Color _getPaymentStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'paid':
        return AppColors.success;
      case 'partial':
        return AppColors.warning;
      case 'pending':
        return AppColors.danger;
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: DataTable(
        columnSpacing: 18,
        headingRowColor: WidgetStateProperty.all(const Color(0xFFF4F6F9)),
        headingRowHeight: 46,
        dataRowMinHeight: 52,
        dataRowMaxHeight: 56,
        columns: [
          DataColumn(label: Text('S.No', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Invoice Number', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Date', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Customer Name', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Mobile', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Items', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Net Wt', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Subtotal', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Tax (GST)', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Discount', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Grand Total', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Paid Amount', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Balance', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Payment Status', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Invoice Status', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
          DataColumn(label: Text('Actions', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary))),
        ],
        rows: invoices.asMap().entries.map((entry) {
          final idx = entry.key + 1;
          final inv = entry.value;
          final payColor = _getPaymentStatusColor(inv.paymentStatus);
          final isConfirmed = inv.invoiceStatus == 'Confirmed';

          return DataRow(
            cells: [
              DataCell(Text('$idx', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
              DataCell(Text(inv.invoiceNumber, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
              DataCell(Text(inv.invoiceDate, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text(inv.customerName, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
              DataCell(Text(inv.customerMobile, style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('${inv.totalItems}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold))),
              DataCell(Text('${inv.totalNetWeight.toStringAsFixed(2)} g', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('₹ ${inv.subtotal.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('₹ ${(inv.cgst + inv.sgst + inv.igst).toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('₹ ${inv.discount.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12))),
              DataCell(Text('₹ ${inv.grandTotal.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
              DataCell(Text('₹ ${inv.paidAmount.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.success))),
              DataCell(Text('₹ ${inv.balanceAmount.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 12, color: inv.balanceAmount > 0 ? AppColors.danger : AppColors.textPrimary))),
              DataCell(
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: payColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: payColor.withValues(alpha: 0.4)),
                  ),
                  child: Text(inv.paymentStatus, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: payColor)),
                ),
              ),
              DataCell(
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: (isConfirmed ? AppColors.success : AppColors.textSecondary).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(inv.invoiceStatus, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: isConfirmed ? AppColors.success : AppColors.textSecondary)),
                ),
              ),
              DataCell(
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'View Invoice',
                      icon: const Icon(Icons.visibility_outlined, size: 18, color: AppColors.textPrimary),
                      onPressed: () => onView(inv),
                    ),
                    IconButton(
                      tooltip: 'Print Invoice',
                      icon: const Icon(Icons.print_outlined, size: 18, color: AppColors.primary),
                      onPressed: () => onPrint(inv),
                    ),
                    IconButton(
                      tooltip: 'Download PDF',
                      icon: const Icon(Icons.picture_as_pdf_outlined, size: 18, color: AppColors.textSecondary),
                      onPressed: () => onDownloadPdf(inv),
                    ),
                    if (isConfirmed)
                      IconButton(
                        tooltip: 'Cancel Invoice',
                        icon: const Icon(Icons.cancel_outlined, size: 18, color: AppColors.danger),
                        onPressed: () => onCancel(inv),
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
