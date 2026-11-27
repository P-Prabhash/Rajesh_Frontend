import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';

class PurchaseCalculationCard extends StatelessWidget {
  final double totalGrossWeight;
  final double totalNetWeight;
  final double subtotal;
  final double makingCharges;
  final double otherCharges;
  final double discount;
  final double grandTotal;
  final double paidAmount;
  final double balanceAmount;

  const PurchaseCalculationCard({
    super.key,
    required this.totalGrossWeight,
    required this.totalNetWeight,
    required this.subtotal,
    required this.makingCharges,
    required this.otherCharges,
    required this.discount,
    required this.grandTotal,
    required this.paidAmount,
    required this.balanceAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Purchase Calculation', style: GoogleFonts.playfairDisplay(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 12),
          _buildRow('Total Gross Weight:', '${totalGrossWeight.toStringAsFixed(2)} g'),
          _buildRow('Total Net Weight:', '${totalNetWeight.toStringAsFixed(2)} g'),
          const Divider(height: 16, color: AppColors.borderColor),
          _buildRow('Stock Subtotal:', '₹ ${subtotal.toStringAsFixed(2)}'),
          _buildRow('Making & Labour Charges:', '₹ ${makingCharges.toStringAsFixed(2)}'),
          if (otherCharges > 0)
            _buildRow('Other Refinement Charges:', '₹ ${otherCharges.toStringAsFixed(2)}'),
          if (discount > 0)
            _buildRow('Discount Received:', '- ₹ ${discount.toStringAsFixed(2)}'),
          const Divider(height: 16, color: AppColors.borderColor),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Grand Purchase Total:', style: GoogleFonts.playfairDisplay(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              Text('₹ ${grandTotal.toStringAsFixed(2)}', style: GoogleFonts.playfairDisplay(fontSize: 19, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
            ],
          ),
          const SizedBox(height: 12),
          _buildRow('Paid Amount:', '₹ ${paidAmount.toStringAsFixed(2)}', isSuccess: true),
          _buildRow('Balance Payable:', '₹ ${balanceAmount.toStringAsFixed(2)}', isDanger: balanceAmount > 0),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isSuccess = false, bool isDanger = false}) {
    Color valColor = AppColors.textPrimary;
    if (isSuccess) valColor = AppColors.success;
    if (isDanger) valColor = AppColors.danger;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary)),
          Text(value, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: valColor)),
        ],
      ),
    );
  }
}
