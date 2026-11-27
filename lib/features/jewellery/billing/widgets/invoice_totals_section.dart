import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/invoice_model.dart';

class InvoiceTotalsSection extends StatelessWidget {
  final InvoiceModel invoice;

  const InvoiceTotalsSection({
    super.key,
    required this.invoice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.sidebarBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor, width: 1.2),
      ),
      child: Column(
        children: [
          _buildRow('Gold/Silver Value', '₹ ${invoice.subtotal.toStringAsFixed(2)}'),
          const SizedBox(height: 8),
          _buildRow('Labour / Making Charges', '₹ ${invoice.makingChargesTotal.toStringAsFixed(2)}'),
          if (invoice.discount > 0) ...[
            const SizedBox(height: 8),
            _buildRow('Special Discount (-)', '₹ ${invoice.discount.toStringAsFixed(2)}', isDiscount: true),
          ],
          const Divider(height: 16, color: AppColors.borderColor),
          _buildRow('Taxable Value', '₹ ${invoice.taxableAmount.toStringAsFixed(2)}'),
          if (invoice.cgst > 0) ...[
            const SizedBox(height: 8),
            _buildRow('CGST (1.5%)', '₹ ${invoice.cgst.toStringAsFixed(2)}'),
            const SizedBox(height: 8),
            _buildRow('SGST (1.5%)', '₹ ${invoice.sgst.toStringAsFixed(2)}'),
          ],
          if (invoice.igst > 0) ...[
            const SizedBox(height: 8),
            _buildRow('IGST (3.0%)', '₹ ${invoice.igst.toStringAsFixed(2)}'),
          ],
          const Divider(height: 20, color: AppColors.borderColor, thickness: 1.5),
          _buildRow('Grand Total', '₹ ${invoice.grandTotal.toStringAsFixed(2)}', isGrandTotal: true),
          const SizedBox(height: 8),
          _buildRow('Amount Paid', '₹ ${invoice.paidAmount.toStringAsFixed(2)}', isPaid: true),
          const SizedBox(height: 8),
          _buildRow('Balance Outstanding', '₹ ${invoice.balanceAmount.toStringAsFixed(2)}', isBalance: invoice.balanceAmount > 0),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isGrandTotal = false, bool isPaid = false, bool isBalance = false, bool isDiscount = false}) {
    Color valColor = AppColors.textPrimary;
    if (isGrandTotal) valColor = AppColors.primaryDark;
    if (isPaid) valColor = AppColors.success;
    if (isBalance) valColor = AppColors.danger;
    if (isDiscount) valColor = AppColors.success;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: isGrandTotal ? 14 : 12.5,
            fontWeight: isGrandTotal ? FontWeight.bold : FontWeight.w500,
            color: isGrandTotal ? AppColors.textPrimary : AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: isGrandTotal ? 15 : 12.5,
            fontWeight: isGrandTotal || isPaid || isBalance ? FontWeight.bold : FontWeight.w600,
            color: valColor,
          ),
        ),
      ],
    );
  }
}
