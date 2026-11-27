import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/gold_gradient_button.dart';

class PawnLoanPaymentScreen extends StatefulWidget {
  const PawnLoanPaymentScreen({super.key});

  @override
  State<PawnLoanPaymentScreen> createState() => _PawnLoanPaymentScreenState();
}

class _PawnLoanPaymentScreenState extends State<PawnLoanPaymentScreen> {
  final _searchCtrl = TextEditingController(text: 'PL-2026-8805');
  final _amountCtrl = TextEditingController(text: '13500.0');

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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Pawn Loan Interest Collection', style: GoogleFonts.playfairDisplay(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  Text('Collect monthly interest payments, partial principal reductions, and print receipts.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                ],
              ),
              GoldGradientButton(
                text: 'Record Interest Payment',
                width: 220,
                height: 42,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Interest payment recorded successfully!'), backgroundColor: AppColors.success),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: TextField(controller: _searchCtrl, decoration: const InputDecoration(labelText: 'Search Pawn Loan No / Customer'))),
                    const SizedBox(width: 16),
                    Expanded(child: TextField(controller: _amountCtrl, decoration: const InputDecoration(labelText: 'Interest Collection Amount (₹)'))),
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
